namespace industry_energy_core;

import std;

inline fn valid_meter_val(v: i64, rollover: i64) -> bool {
    return v >= 0 && v < rollover;
}
