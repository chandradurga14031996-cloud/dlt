"""Metrics and artifact fingerprints shared by CPU and PYNQ validation."""
import hashlib

import numpy as np


def metrics(labels, predictions):
    confusion = np.bincount(4 * labels + predictions, minlength=16).reshape(4, 4)
    true_positives = confusion.diagonal()
    actual = confusion.sum(axis=1)
    predicted = confusion.sum(axis=0)
    f1 = 2 * true_positives / np.maximum(actual + predicted, 1)
    return {
        "accuracy": float(np.mean(labels == predictions)),
        "macro_f1": float(np.mean(f1)),
        "class_f1": {name: float(f1[i]) for i, name in enumerate("NSVF")},
        "class_support": {name: int(actual[i]) for i, name in enumerate("NSVF")},
        "confusion_matrix": confusion.tolist(),
    }


def sha(path):
    digest = hashlib.sha256()
    with path.open("rb") as stream:
        for block in iter(lambda: stream.read(1 << 20), b""):
            digest.update(block)
    return digest.hexdigest()
