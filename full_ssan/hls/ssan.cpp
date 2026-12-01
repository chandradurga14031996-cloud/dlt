#include <cstdint>
#include <climits>
#ifdef SSAN_HLS
#include <ap_axi_sdata.h>
#include <hls_stream.h>
#endif
#include "parameters.hpp"

namespace {
using Sample = int32_t;
using Sum = int64_t;
constexpr int positions = 45;
constexpr int channels = 24;
constexpr int queries = 16;
constexpr int features = channels * positions;
constexpr int packet_words = 186;
constexpr int lanes = 4;
#ifdef SSAN_HLS
using SpikeMask = ap_uint<45>;
#else
using SpikeMask = uint64_t;
#endif
constexpr Sample one = Sample(1) << fractional_bits;
constexpr uint32_t signature = 0x53530000u;

Sample narrow(Sum value) {
    if (value > INT32_MAX) return INT32_MAX;
    if (value < INT32_MIN) return INT32_MIN;
    return static_cast<Sample>(value);
}

// Round to nearest, ties away from zero. Widen products before requantizing.
Sum rounded_shift(Sum value, unsigned shift) {
    if (shift == 0) return value;
    const Sum half = Sum(1) << (shift - 1);
    return value < 0 ? -((-value + half) >> shift) : (value + half) >> shift;
}

Sample affine(Sample value, Sample scale, Sample bias) {
    const Sum product = Sum(value) * scale;
#pragma HLS RESOURCE variable=product core=Mul_LUT
    return narrow(rounded_shift(product, fractional_bits) + bias);
}

bool lif(Sample current, Sample &membrane) {
    const Sum leakage = Sum(membrane) * beta_fixed;
#pragma HLS RESOURCE variable=leakage core=Mul_LUT
    const Sum potential = rounded_shift(leakage, fractional_bits) + current;
    const bool spike = potential > one;
    membrane = narrow(potential - (spike ? one : 0));
    return spike;
}

Sample gelu(Sample value) {
    if (value <= -8 * one) return 0;
    if (value >= 8 * one) return value;
    const Sum index = rounded_shift(Sum(value) + 8 * one, fractional_bits - gelu_table_bits);
    return gelu_table[index];
}

#if SSAN_ENHANCED
Sample sigmoid(Sample value) {
    if (value <= -8 * one) return 0;
    if (value >= 8 * one) return one;
    const Sum index = rounded_shift(Sum(value) + 8 * one, fractional_bits - sigmoid_table_bits);
    return sigmoid_table[index];
}
#endif

template <int Inputs, int Outputs>
void dense(const Sample input[Inputs], const PackedWeight weights[Outputs * ((Inputs + lanes - 1) / lanes)],
           const uint8_t shifts[Outputs], const Sample bias[Outputs], Sample output[Outputs]) {
    constexpr int groups = (Inputs + lanes - 1) / lanes;
    constexpr int weight_sign = 1 << (weight_bits - 1);
    constexpr uint64_t weight_mask = (uint64_t(1) << weight_bits) - 1;
#pragma HLS ARRAY_PARTITION variable=input cyclic factor=4 dim=1
    for (int row = 0; row < Outputs; ++row) {
        Sum partial[lanes] = {};
#pragma HLS ARRAY_PARTITION variable=partial complete dim=1
        for (int group = 0; group < groups; ++group) {
#pragma HLS PIPELINE II=1
            const PackedWeight word = weights[row * groups + group];
            for (int lane = 0; lane < lanes; ++lane) {
#pragma HLS UNROLL
                const int column = group * lanes + lane;
                const int bits = static_cast<int>((word >> (lane * weight_bits)) & weight_mask);
                const int16_t coefficient = (bits ^ weight_sign) - weight_sign;
                const Sample value = column < Inputs ? input[column] : 0;
                if (coefficient != 0 && value != 0) {
                    const Sum product = Sum(value) * coefficient;
#pragma HLS RESOURCE variable=product core=Mul_LUT
                    partial[lane] += product;
                }
            }
        }
        const Sum dot = partial[0] + partial[1] + partial[2] + partial[3];
        output[row] = narrow(rounded_shift(dot, shifts[row]) + bias[row]);
    }
}

void first_convolution(const Sample input[packet_words], Sample currents[16][90]) {
    // The ECG window is constant over timesteps. Evaluate its first convolution once.
    for (int channel = 0; channel < 16; ++channel) {
        for (int position = 0; position < 90; ++position) {
            Sample maximum = INT32_MIN;
            for (int offset = 0; offset < 2; ++offset) {
                Sum dot = 0;
                for (int kernel = 0; kernel < 5; ++kernel) {
#pragma HLS UNROLL
                    const int index = 2 * position + offset + kernel - 2;
                    if (index >= 0 && index < 180) {
                        const Sum product = Sum(input[index]) * conv1_weight[channel * 5 + kernel];
#pragma HLS RESOURCE variable=product core=Mul_LUT
                        dot += product;
                    }
                }
                const Sample current = narrow(rounded_shift(dot, fractional_bits) + conv1_bias[channel]);
                if (current > maximum) maximum = current;
            }
            currents[channel][position] = maximum;
        }
    }
}

void second_convolution(const bool spikes[16][90], bool output[channels][positions],
                        Sample membrane[channels][positions]) {
    for (int channel = 0; channel < channels; ++channel) {
        for (int position = 0; position < positions; ++position) {
            Sample maximum = INT32_MIN;
            for (int offset = 0; offset < 2; ++offset) {
                Sum current = conv2_bias[channel];
                for (int input = 0; input < 16; ++input) {
#pragma HLS PIPELINE II=1
                    for (int kernel = 0; kernel < 3; ++kernel) {
#pragma HLS UNROLL
                        const int index = 2 * position + offset + kernel - 1;
                        if (index >= 0 && index < 90 && spikes[input][index]) {
                            current += conv2_weight[(channel * 16 + input) * 3 + kernel];
                        }
                    }
                }
                const Sample candidate = narrow(current);
                if (candidate > maximum) maximum = candidate;
            }
            output[channel][position] = lif(maximum, membrane[channel][position]);
        }
    }
}

template <int Outputs>
void project_spikes(const bool spikes[channels][positions],
                    const Sample weights[Outputs * channels], const Sample bias[Outputs],
                    Sample membrane[Outputs][positions], bool projected[Outputs][positions]) {
    // Binary activations turn the trained Po2 projections into signed selection and addition.
    for (int channel = 0; channel < Outputs; ++channel) {
        for (int position = 0; position < positions; ++position) {
            Sum current = bias[channel];
            for (int input = 0; input < channels; ++input) {
#pragma HLS PIPELINE II=1
                if (spikes[input][position]) current += weights[channel * channels + input];
            }
            projected[channel][position] = lif(narrow(current), membrane[channel][position]);
        }
    }
}

void attention(const bool signal[channels][positions], const bool q[queries][positions],
               const bool k[queries][positions], const bool v[channels][positions],
               Sample output[features]) {
    SpikeMask key_rows[queries], value_rows[channels];
    for (int key = 0; key < queries; ++key) {
        SpikeMask mask = 0;
        for (int position = 0; position < positions; ++position) {
#pragma HLS PIPELINE II=1
            mask = (mask << 1) | k[key][position];
        }
        key_rows[key] = mask;
    }
    for (int channel = 0; channel < channels; ++channel) {
        SpikeMask mask = 0;
        for (int position = 0; position < positions; ++position) {
#pragma HLS PIPELINE II=1
            mask = (mask << 1) | v[channel][position];
        }
        value_rows[channel] = mask;
    }
    uint8_t kv[queries][channels];
    for (int key = 0; key < queries; ++key) {
        for (int channel = 0; channel < channels; ++channel) {
#pragma HLS PIPELINE II=1
            // Parallel pairwise sums reduce a 45-bit AND to its population count.
            uint64_t paired = static_cast<uint64_t>(key_rows[key] & value_rows[channel]);
            paired -= (paired >> 1) & 0x5555555555555555ULL;
            paired = (paired & 0x3333333333333333ULL) + ((paired >> 2) & 0x3333333333333333ULL);
            paired = (paired + (paired >> 4)) & 0x0f0f0f0f0f0f0f0fULL;
            paired += paired >> 8;
            paired += paired >> 16;
            paired += paired >> 32;
            kv[key][channel] = static_cast<uint8_t>(paired & 0x3f);
        }
    }
    for (int channel = 0; channel < channels; ++channel) {
        for (int position = 0; position < positions; ++position) {
            unsigned count = 0;
            for (int key = 0; key < queries; ++key) {
#pragma HLS PIPELINE II=1
                if (q[key][position]) count += kv[key][channel];
            }
            const Sample residual = static_cast<Sample>(count) * (one / 4) +
                                    (signal[channel][position] ? one : 0);
            output[channel * positions + position] =
                affine(residual, attention_scale[channel], attention_bias[channel]);
        }
    }
}

#if SSAN_ENHANCED
void channel_attention(Sample value[features]) {
    Sample average[channels], compressed[6], gate[channels];
    for (int channel = 0; channel < channels; ++channel) {
        Sum total = 0;
        for (int position = 0; position < positions; ++position) {
#pragma HLS PIPELINE II=1
            total += value[channel * positions + position];
        }
        average[channel] = static_cast<Sample>(total / positions);
    }
    dense<channels, 6>(average, se1_weight, se1_shift, se1_bias, compressed);
    for (int node = 0; node < 6; ++node) {
        if (compressed[node] < 0) compressed[node] = 0;
    }
    dense<6, channels>(compressed, se2_weight, se2_shift, se2_bias, gate);
    for (int channel = 0; channel < channels; ++channel) {
        const Sample scale = sigmoid(gate[channel]);
        for (int position = 0; position < positions; ++position) {
#pragma HLS PIPELINE II=1
            const int index = channel * positions + position;
            value[index] = affine(value[index], scale, 0);
        }
    }
}
#endif

uint32_t classify(const Sample packet[packet_words]) {
    Sample first_current[16][90];
    Sample m1[16][90] = {}, m2[channels][positions] = {};
    Sample mq[queries][positions] = {}, mk[queries][positions] = {}, mv[channels][positions] = {};
    Sample mstage1[2] = {};
    unsigned normal_count = 0, abnormal_count = 0;
    Sum accumulated[features] = {};
    Sample fused_input[features + 6];
#pragma HLS ARRAY_PARTITION variable=fused_input cyclic factor=4 dim=1
    for (int rr = 0; rr < 6; ++rr) fused_input[features + rr] = packet[180 + rr];
    first_convolution(packet, first_current);

    for (unsigned step = 1; step <= max_timesteps; ++step) {
        bool spikes1[16][90], spikes2[channels][positions];
        bool q[queries][positions], k[queries][positions], v[channels][positions];
        for (int channel = 0; channel < 16; ++channel) {
            for (int position = 0; position < 90; ++position) {
#pragma HLS PIPELINE II=1
                spikes1[channel][position] = lif(first_current[channel][position], m1[channel][position]);
            }
        }
        second_convolution(spikes1, spikes2, m2);
        project_spikes<queries>(spikes2, query_weight, query_bias, mq, q);
        project_spikes<queries>(spikes2, key_weight, key_bias, mk, k);
        project_spikes<channels>(spikes2, value_weight, value_bias, mv, v);
        attention(spikes2, q, k, v, fused_input);
#if SSAN_ENHANCED
        channel_attention(fused_input);
#endif
        for (int i = 0; i < features; ++i) {
#pragma HLS PIPELINE II=1
            accumulated[i] += fused_input[i];
        }
        if (exit_step != 0 && step <= exit_step) {
            Sample normal_abnormal[2];
            dense<features + 6, 2>(fused_input, stage1_weight, stage1_shift, stage1_bias, normal_abnormal);
            normal_count += lif(normal_abnormal[0], mstage1[0]);
            abnormal_count += lif(normal_abnormal[1], mstage1[1]);
            const bool regular = packet[182] >= rr_min && packet[182] <= rr_max &&
                                 packet[185] >= rr_min && packet[185] <= rr_max;
            if (step == exit_step && regular && normal_count >= min_normal_spikes && abnormal_count == 0) {
                return signature | (step << 4);
            }
        }
    }
    // The original feature projection and fusion BN are affine. Their mean can
    // be evaluated once by composing them with the first specialist layer.
    for (int i = 0; i < features; ++i) {
#pragma HLS PIPELINE II=1
        fused_input[i] = static_cast<Sample>(accumulated[i] / max_timesteps);
    }
    Sample hidden[specialist_width];
    dense<features + 6, specialist_width>(fused_input, specialist1_weight, specialist1_shift,
                                          specialist1_bias, hidden);
    for (int i = 0; i < specialist_width; ++i) {
        hidden[i] = affine(gelu(hidden[i]), specialist1_bn_scale[i], specialist1_bn_bias[i]);
    }
    Sample logits[4];
#if SSAN_ENHANCED
    Sample second[128], residual[4];
    dense<specialist_width, 128>(hidden, specialist2_weight, specialist2_shift, specialist2_bias, second);
    for (int i = 0; i < 128; ++i) {
        second[i] = affine(gelu(second[i]), specialist2_bn_scale[i], specialist2_bn_bias[i]);
    }
    dense<128, 4>(second, final_weight, final_shift, final_bias, logits);
    dense<features + 6, 4>(fused_input, residual_weight, residual_shift, residual_bias, residual);
    for (int i = 0; i < 4; ++i) logits[i] = narrow(Sum(logits[i]) + residual[i]);
#else
    dense<specialist_width, 4>(hidden, final_weight, final_shift, final_bias, logits);
#endif
    unsigned best = 0;
    for (unsigned i = 1; i < 4; ++i) {
        if (logits[i] > logits[best]) best = i;
    }
    return signature | (max_timesteps << 4) | best;
}
}  // namespace

#ifdef SSAN_HLS
using AxisWord = ap_axiu<32, 0, 0, 0>;
void ssan_accelerator(hls::stream<AxisWord> &input, hls::stream<AxisWord> &output) {
#pragma HLS INTERFACE axis register both port=input
#pragma HLS INTERFACE axis register both port=output
#pragma HLS INTERFACE ap_ctrl_none port=return
    Sample packet[packet_words];
    unsigned count = 0;
    bool valid = true;
    AxisWord word;
    do {
        word = input.read();
        if (count < packet_words) {
            const ap_int<32> signed_data = word.data;
            packet[count++] = signed_data.to_int();
        } else {
            valid = false;
        }
        if (word.keep != 15) valid = false;
    } while (!word.last);
    AxisWord result;
    result.data = valid && count == packet_words ? classify(packet) : (signature | 0x8000);
    result.keep = 15;
    result.strb = 15;
    result.last = 1;
    output.write(result);
}
#else
#include <cstdio>
#ifdef _WIN32
#include <fcntl.h>
#include <io.h>
#endif

int main() {
#ifdef _WIN32
    if (_setmode(_fileno(stdin), _O_BINARY) == -1 ||
        _setmode(_fileno(stdout), _O_BINARY) == -1) return 1;
#endif
    Sample packet[packet_words];
    size_t count = 0;
    while ((count = std::fread(packet, sizeof(Sample), packet_words, stdin)) == packet_words) {
        const uint32_t result = classify(packet);
        if (std::fwrite(&result, sizeof(result), 1, stdout) != 1) return 1;
    }
    return count != 0 || std::ferror(stdin) || std::fflush(stdout) != 0;
}
#endif
