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

    let e1 = education_grader::grade(false, sc[..], ws[..], 2);
    assert(!e1.ok && e1.rc == 1);
    let e2a = education_grader::grade(true, sc[..], ws[..], 0);
    assert(!e2a.ok && e2a.rc == 2);
    let neg_sc: const i64[2] = [-1, 50];
    let e2b = education_grader::grade(true, neg_sc[..], ws[..], 2);
    assert(!e2b.ok && e2b.rc == 2);
    let sc_b: const i64[2] = [85, 85];
    let gb = education_grader::grade(true, sc_b[..], ws[..], 2);
    assert(gb.ok && gb.grade_band == 3);
    let sc_c: const i64[2] = [65, 65];
    let gc = education_grader::grade(true, sc_c[..], ws[..], 2);
    assert(gc.ok && gc.grade_band == 2);
    let sc_f: const i64[2] = [40, 40];
    let gf = education_grader::grade(true, sc_f[..], ws[..], 2);
    assert(gf.ok && gf.grade_band == 1);
    assert(education_grader::grader_diagnostic(0) == "ok");
    assert(education_grader::grader_diagnostic(1) == "uncompiled_submission_zero_score");
    assert(education_grader::grader_diagnostic(2) == "invalid_item_score_or_weight");
    print("E2E OK");
}
