import std;
import test_race from "..";

fn main() {
    let tids:   i64[3] = [0, 1, 0];
    let ops_ww: i64[3] = [1, 1, 0]; // T0 write -> T1 write => data race
    let r1 = test_race::replay_schedule(2, tids[..], ops_ww[..]);
    assert(r1.ok && r1.steps_run == 3 && r1.race_detected);

    let ops_rr: i64[3] = [0, 0, 1];
    let r2 = test_race::replay_schedule(2, tids[..], ops_rr[..]);
    assert(r2.ok && !r2.race_detected);

    let bad = test_race::replay_schedule(1, tids[..], ops_rr[..]);
    assert(!bad.ok && bad.rc == 2);
    assert(test_race::race_diagnostic(bad.rc) == "schedule_thread_out_of_range");
    assert(test_race::race_diagnostic(99) == "unknown_error");
    let e1 = test_race::replay_schedule(0, tids[..], ops_ww[..]);
    assert(!e1.ok && e1.rc == 1);
    print("E2E OK");
}
