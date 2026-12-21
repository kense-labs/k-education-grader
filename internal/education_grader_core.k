namespace education_grader_core;

import std;

inline fn letter_grade(score: i64) -> i64 {
    if score >= 90 { return 4; } // A
    if score >= 80 { return 3; } // B
    if score >= 60 { return 2; } // C
    return 1;                    // F
}
