namespace education_grader;

import std;
import .internal.education_grader_core;

struct GradeReport {
    ok:          bool = false,
    rc:          i64  = 0,
    total_score: i64  = 0,
    grade_band:  i64  = 0,
}

inline fn grader_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "uncompiled_submission_zero_score"; }
    if rc == 2 { return "invalid_item_score_or_weight"; }
    return "rubric_weights_must_sum_to_100";
}

inline fn grade(compiled: bool, scores: const i64[:], weights: const i64[:], n: i64) -> GradeReport {
    if !compiled {
        return GradeReport { ok: false, rc: 1, total_score: 0, grade_band: 1 };
    }
    if n <= 0 || n > scores.len || n > weights.len {
        return GradeReport { ok: false, rc: 2, .. };
    }
    var w_sum:    i64 = 0;
    var weighted: i64 = 0;
    for i in 0..n {
        if scores[i] < 0 || scores[i] > 100 || weights[i] < 0 {
            return GradeReport { ok: false, rc: 2, .. };
        }
        w_sum += weights[i];
        weighted += scores[i] * weights[i];
    }
    if w_sum != 100 {
        return GradeReport { ok: false, rc: 3, .. };
    }
    let total = weighted / 100;
    return GradeReport { ok: true, rc: 0, total_score: total, grade_band: education_grader_core::letter_grade(total) };
}
