namespace test_race_core;

import std;

inline fn valid_tid(tid: i64, threads: i64) -> bool {
    return tid >= 0 && tid < threads;
}
