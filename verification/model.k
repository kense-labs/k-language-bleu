import std;
import math;
import language_bleu from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let ns = [0, 1, 4, 32];
    let ref_t = [1, 2, 3, 4];
    for ni in 0..4 {
        let n = ns[ni];
        for match_all in 0..2 {
            var cand: i64[>..] = [];
            for i in 0..n { cand.push(if match_all == 1 { (i % 4) + 1 } else { 99 }); }
            let res = language_bleu::score_translation(cand[..], ref_t[..]);
            let expected = n >= 1 && n <= 32;
            let post = if expected {
                res.rc == 0 && res.bleu >= 0.0 && res.bleu <= 1.0 + 1.0e-12 && (match_all == 1 || res.clipped_hits == 0)
            } else {
                res.rc == 1
            };
            law(idx, expected, res.ok, post);
            idx += 1;
        }
    }
}
