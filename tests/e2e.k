import std;
import math;
import language_bleu from "..";

fn main() {
    let c = [1, 2, 3];
    let r = [1, 2, 3];
    let s = language_bleu::score_translation(c[..], r[..]);
    assert(s.ok && abs(s.bleu - 1.0) < 1.0e-12 && s.clipped_hits == 3);

    let dup = [1, 1, 1];
    let sd = language_bleu::score_translation(dup[..], r[..]);
    assert(sd.ok && sd.clipped_hits == 1 && abs(sd.precision - (1.0 / 3.0)) < 1.0e-12);

    var empty: i64[>..] = [];
    let bad = language_bleu::score_translation(empty[..], r[..]);
    assert(!bad.ok && bad.rc == 1);
    assert(language_bleu::bleu_diagnostic(bad.rc) == "candidate and reference must have length in 1..32");

    let short_c = [1];
    let sb = language_bleu::score_translation(short_c[..], r[..]);
    assert(sb.ok && sb.bp < 1.0 && sb.bleu < 1.0);
    assert(language_bleu::bleu_diagnostic(0) == "ok");
    print("E2E OK");
}
