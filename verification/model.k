import std;
import education_grader from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let comps: const bool[2] = [false, true];
    let w1s:   const i64[4]  = [30, 50, 60, 70];
    let s1s:   const i64[2]  = [80, 101];
    for ci in 0..2 {
        for wi in 0..4 {
            for si in 0..2 {
                let sc: const i64[2] = [100, s1s[si]];
                let ws: const i64[2] = [40, w1s[wi]];
                let exp = comps[ci] && s1s[si] <= 100 && (40 + w1s[wi] == 100);
                let r = education_grader::grade(comps[ci], sc[..], ws[..], 2);
                let post = if exp { r.rc == 0 && r.total_score == (4000 + 60 * s1s[si]) / 100 } else { r.rc > 0 };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
