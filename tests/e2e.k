import std;
import math;
import ml_logistic from "..";

fn main() {
    let w = [1.0, -1.0];
    let x = [2.0, 2.0];
    let r = ml_logistic::probability(w[..], x[..], 0.0, 0.5);
    assert(r.ok && abs(r.prob - 0.5) < 1.0e-12 && r.label == 1);

    let bad = ml_logistic::probability(w[..], x[..], 0.0, 0.0);
    assert(!bad.ok && bad.rc == 2);
    assert(ml_logistic::logistic_diagnostic(bad.rc) == "classification threshold must be in (0, 1)");

    let xneg = [-20.0, 20.0];
    let rn = ml_logistic::probability(w[..], xneg[..], 0.0, 0.5);
    assert(rn.ok && rn.prob >= 0.0 && rn.prob < 1.0e-6 && rn.label == 0);

    let x1 = [1.0];
    let b1 = ml_logistic::probability(w[..], x1[..], 0.0, 0.5);
    assert(!b1.ok && b1.rc == 1);
    assert(ml_logistic::logistic_diagnostic(0) == "ok");
    assert(ml_logistic::logistic_diagnostic(1) == "feature dimension mismatch");
    print("E2E OK");
}
