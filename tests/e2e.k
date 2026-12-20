import std;
import education_grader from "..";

fn main() {
    let sc: const i64[2] = [80, 100];
    let ws: const i64[2] = [40, 60];
    let r = education_grader::grade(true, sc[..], ws[..], 2);
    assert(r.ok && r.total_score == 92 && r.grade_band == 4);

    let bad_w: const i64[2] = [40, 50];
    let bad = education_grader::grade(true, sc[..], bad_w[..], 2);
    assert(!bad.ok && bad.rc == 3);
    assert(education_grader::grader_diagnostic(bad.rc) == "rubric_weights_must_sum_to_100");
    print("E2E OK");
}
