import std;
import math;
import science_roots from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for r_i in 0..5 {
        let target = r_i * 1.0; // roots at 0, 1, 2, 3, 4; bracket [0, 3]
        for max_it in 0..2 {
            let mi = if max_it == 0 { 1 } else { 60 };
            let res = science_roots::find_root(0.0, 0.0, 1.0, -target, 0.0, 3.0, 1.0e-8, mi);
            let bracketed = target >= 0.0 && target <= 3.0;
            let at_end = target == 0.0 || target == 3.0;
            let exp = bracketed && (at_end || mi >= 40);
            let post = if exp {
                res.rc == 0 && abs(res.root - target) < 1.0e-7 && res.residual <= 1.0e-7
            } else {
                res.rc > 0
            };
            law(idx, exp, res.ok, post);
            idx += 1;
        }
    }
}
