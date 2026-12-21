namespace ml_logistic;

import std;
import math;
import .internal.ml_logistic_core;

struct LogisticPred {
    ok:    bool = false,
    rc:    i64  = 0,
    logit: f64  = 0.0,
    prob:  f64  = 0.0,
    label: i64  = 0,
}

inline fn logistic_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "feature dimension mismatch"; }
    return "classification threshold must be in (0, 1)";
}

inline fn probability(w: const f64[:], x: const f64[:], bias: f64, thresh: f64) -> LogisticPred {
    let n = w.len;
    if n < 1 || x.len != n {
        return LogisticPred { ok: false, rc: 1, .. };
    }
    if thresh <= 0.0 || thresh >= 1.0 {
        return LogisticPred { ok: false, rc: 2, .. };
    }
    var z = bias;
    for i in 0..n { z += w[i] * x[i]; }
    let p = ml_logistic_core::stable_sigmoid(z);
    let lbl: i64 = if p >= thresh { 1 } else { 0 };
    return LogisticPred { ok: true, rc: 0, logit: z, prob: p, label: lbl };
}
