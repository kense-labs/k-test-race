namespace test_race;

import std;
import .internal.test_race_core;

struct ReplayReport {
    ok:            bool = false,
    rc:            i64  = 0,
    steps_run:     i64  = 0,
    race_detected: bool = false,
}

inline fn race_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_thread_count_or_schedule"; }
    if rc == 2 { return "schedule_thread_out_of_range"; }
    return "unknown_error";
}

// ops[i]: 0=read, 1=write on shared var; tids[i]: thread id
inline fn replay_schedule(threads: i64, tids: const i64[:], ops: const i64[:]) -> ReplayReport {
    if threads <= 0 || threads > 8 || tids.len == 0 || tids.len != ops.len {
        return ReplayReport { ok: false, rc: 1, .. };
    }
    var prev_tid:  i64 = -1;
    var prev_step: i64 = -1;
    var race = false;
    for i in 0..tids.len {
        let tid = tids[i];
        let step = ops[i];
        if !test_race_core::valid_tid(tid, threads) || (step != 0 && step != 1) {
            return ReplayReport { ok: false, rc: 2, .. };
        }
        if prev_tid >= 0 && prev_tid != tid {
            if step == 1 && prev_step == 1 {
                race = true;
            }
        }
        prev_tid = tid;
        prev_step = step;
    }
    return ReplayReport { ok: true, rc: 0, steps_run: tids.len, race_detected: race };
}
