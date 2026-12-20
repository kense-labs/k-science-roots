import std;
import math;
import science_roots from "..";

fn main() {
    // x^2 - 2 = 0 on [0, 2]
    let r = science_roots::find_root(0.0, 1.0, 0.0, -2.0, 0.0, 2.0, 1.0e-10, 80);
    assert(r.ok && abs(r.root - sqrt(2.0)) < 1.0e-9 && r.residual < 1.0e-9);

    let bad = science_roots::find_root(0.0, 1.0, 0.0, 1.0, 0.0, 2.0, 1.0e-8, 40);
    assert(!bad.ok && bad.rc == 2);
    assert(science_roots::roots_diagnostic(bad.rc) == "root not bracketed");

    // Exact endpoint root: x - 2 = 0 on [0, 2]
    let end_r = science_roots::find_root(0.0, 0.0, 1.0, -2.0, 0.0, 2.0, 1.0e-10, 10);
    assert(end_r.ok && abs(end_r.root - 2.0) < 1.0e-12);

    let bad1 = science_roots::find_root(0.0, 1.0, 0.0, -2.0, 2.0, 0.0, 1.0e-8, 20);
    assert(!bad1.ok && bad1.rc == 1);
    assert(science_roots::roots_diagnostic(0) == "ok");
    assert(science_roots::roots_diagnostic(1) == "invalid bracket or tolerance");
    let lo_r = science_roots::find_root(0.0, 0.0, 1.0, 0.0, 0.0, 2.0, 1.0e-10, 10);
    assert(lo_r.ok && lo_r.iters == 0 && abs(lo_r.root) < 1.0e-12);
    let nc = science_roots::find_root(0.0, 1.0, 0.0, -2.0, 0.0, 2.0, 1.0e-12, 1);
    assert(!nc.ok && nc.rc == 3);
    assert(science_roots::roots_diagnostic(3) == "maximum iterations exceeded");
    print("E2E OK");
}
