#include <ap_axi_sdata.h>
#include <hls_stream.h>
#include <cstdint>
#include <fstream>
#include <iostream>

using AxisWord = ap_axiu<32, 0, 0, 0>;
void ssan_accelerator(hls::stream<AxisWord> &, hls::stream<AxisWord> &);

int main(int argc, char **argv) {
    if (argc != 2) return 1;
    std::ifstream vectors(argv[1]);
    unsigned beats = 0;
    if (!(vectors >> beats) || !beats) return 1;
    hls::stream<AxisWord> input, output;
    for (unsigned beat = 0; beat < beats; ++beat) {
        uint32_t expected;
        if (!(vectors >> expected)) return 1;
        for (int i = 0; i < 186; ++i) {
            int32_t sample;
            if (!(vectors >> sample)) return 1;
            AxisWord value;
            value.data = static_cast<uint32_t>(sample);
            value.keep = 15;
            value.strb = 15;
            value.last = i == 185;
            input.write(value);
        }
        ssan_accelerator(input, output);
        if (output.empty()) return 1;
        const AxisWord result = output.read();
        if (result.data != expected || result.last != 1 || result.keep != 15 || !output.empty() ||
            !input.empty()) {
            std::cerr << "AXI result mismatch on beat " << beat << '\n';
            return 1;
        }
    }

    // A short packet must return the invalid-frame code and consume its TLAST.
    AxisWord short_packet;
    short_packet.data = 0;
    short_packet.keep = 15;
    short_packet.strb = 15;
    short_packet.last = 1;
    input.write(short_packet);
    ssan_accelerator(input, output);
    if (output.empty()) return 1;
    const AxisWord malformed = output.read();
    return malformed.data != 0x53538000u || malformed.last != 1 || !input.empty() || !output.empty();
}
