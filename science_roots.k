namespace science_roots;

import std;
import math;
import .internal.science_roots_core;

struct RootResult {
    ok:       bool = false,
    rc:       i64  = 0,
    root:     f64  = 0.0,
    residual: f64  = 0.0,
    iters:    i64  = 0,
}

inline fn roots_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid bracket or tolerance"; }
    if rc == 2 { return "root not bracketed"; }
    return "maximum iterations exceeded";
}

inline fn find_root(a: f64, b: f64, c: f64, d: f64, lo: f64, hi: f64, tol: f64, max_iter: i64) -> RootResult {
    if lo >= hi || tol <= 0.0 || max_iter < 1 {
        return RootResult { ok: false, rc: 1, .. };
    }
    var x0 = lo;
    var x1 = hi;
    var flo = science_roots_core::eval_cubic(a, b, c, d, x0);
    var fhi = science_roots_core::eval_cubic(a, b, c, d, x1);
    if flo * fhi > 0.0 {
        return RootResult { ok: false, rc: 2, .. };
    }
    if abs(flo) <= tol {
        return RootResult { ok: true, rc: 0, root: x0, residual: abs(flo), iters: 0 };
    }
    if abs(fhi) <= tol {
        return RootResult { ok: true, rc: 0, root: x1, residual: abs(fhi), iters: 0 };
    }
    for it in 1..(max_iter + 1) {
        let mid = 0.5 * (x0 + x1);
        let fm = science_roots_core::eval_cubic(a, b, c, d, mid);
        if abs(fm) <= tol || 0.5 * (x1 - x0) <= tol {
            return RootResult { ok: true, rc: 0, root: mid, residual: abs(fm), iters: it };
        }
        if flo * fm <= 0.0 {
            x1 = mid;
            fhi = fm;
        } else {
            x0 = mid;
            flo = fm;
        }
    }
    return RootResult { ok: false, rc: 3, root: 0.5 * (x0 + x1), residual: abs(science_roots_core::eval_cubic(a, b, c, d, 0.5 * (x0 + x1))), iters: max_iter };
}
