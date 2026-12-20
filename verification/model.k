import std;
import test_race from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for threads in 1..3 {
        for t1 in 0..2 {
            for op0 in 0..2 {
                for op1 in 0..2 {
                    let tids: i64[2] = [0, t1];
                    let ops:  i64[2] = [op0, op1];
                    let exp = t1 < threads;
                    let want_race = exp && t1 != 0 && op0 == 1 && op1 == 1;
                    let r = test_race::replay_schedule(threads, tids[..], ops[..]);
                    let post = if exp {
                        r.rc == 0 && r.steps_run == 2 && r.race_detected == want_race
                    } else {
                        r.rc == 2 && !r.race_detected
                    };
                    law(idx, exp, r.ok, post);
                    idx += 1;
                }
            }
        }
    }
}
