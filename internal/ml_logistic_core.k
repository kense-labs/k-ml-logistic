namespace ml_logistic_core;

import std;
import math;

inline fn stable_sigmoid(z: f64) -> f64 {
    if z >= 0.0 {
        return 1.0 / (1.0 + exp(-z));
    }
    let ez = exp(z);
    return ez / (1.0 + ez);
}
