namespace language_bleu;

import std;
import math;
import .internal.language_bleu_core;

struct BleuScore {
    ok:           bool = false,
    rc:           i64  = 0,
    clipped_hits: i64  = 0,
    precision:    f64  = 0.0,
    bp:           f64  = 0.0,
    bleu:         f64  = 0.0,
}

inline fn bleu_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    return "candidate and reference must have length in 1..32";
}

inline fn score_translation(cand: const i64[:], ref_toks: const i64[:]) -> BleuScore {
    if cand.len < 1 || ref_toks.len < 1 || cand.len > 32 || ref_toks.len > 32 {
        return BleuScore { ok: false, rc: 1, .. };
    }
    var used: bool[32] = [false; 32];
    var hits: i64      = 0;
    for i in 0..cand.len {
        for j in 0..ref_toks.len {
            if !used[j] && cand[i] == ref_toks[j] {
                used[j] = true;
                hits += 1;
                break;
            }
        }
    }
    let prec = (hits * 1.0) / (cand.len * 1.0);
    let bp = language_bleu_core::brevity_penalty(cand.len, ref_toks.len);
    return BleuScore { ok: true, rc: 0, clipped_hits: hits, precision: prec, bp: bp, bleu: bp * prec };
}
