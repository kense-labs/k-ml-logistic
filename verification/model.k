import std;
import ml_logistic from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let ths = [0.0, 0.5, 1.0];
    let zs = [-5.0, 0.0, 5.0];
    let w = [1.0];
    for ti in 0..3 {
        let th = ths[ti];
        for zi in 0..3 {
            let x = [zs[zi]];
            let res = ml_logistic::probability(w[..], x[..], 0.0, th);
            let expected = th > 0.0 && th < 1.0;
            let post = if expected {
                res.rc == 0 && res.prob > 0.0 && res.prob < 1.0 && res.label == (if zs[zi] >= 0.0 { 1 } else { 0 })
            } else {
                res.rc == 2
            };
            law(idx, expected, res.ok, post);
            idx += 1;
        }
    }
}
