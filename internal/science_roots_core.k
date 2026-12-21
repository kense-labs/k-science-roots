namespace science_roots_core;

import std;

inline fn eval_cubic(a: f64, b: f64, c: f64, d: f64, x: f64) -> f64 {
    return ((a * x + b) * x + c) * x + d;
}
