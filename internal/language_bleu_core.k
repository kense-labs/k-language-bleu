namespace language_bleu_core;

import std;
import math;

inline fn brevity_penalty(c_len: i64, r_len: i64) -> f64 {
    if c_len >= r_len { return 1.0; }
    return exp(1.0 - (r_len * 1.0) / (c_len * 1.0));
}
