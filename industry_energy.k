namespace industry_energy;

import std;
import .internal.industry_energy_core;

struct EnergyTotal {
    ok:              bool = false,
    rc:              i64  = 0,
    consumed:        i64  = 0,
    valid_intervals: i64  = 0,
}

inline fn energy_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_meter_configuration_or_value"; }
    return "insufficient_valid_meter_readings";
}

inline fn sum_readings(readings: const i64[:], quals: const i64[:], n: i64, rollover: i64) -> EnergyTotal {
    if n < 2 || n > readings.len || n > quals.len || rollover <= 0 {
        return EnergyTotal { ok: false, rc: 1, .. };
    }
    var has_prev = false;
    var prev:  i64 = 0;
    var total: i64 = 0;
    var ivs:   i64 = 0;
    for i in 0..n {
        if quals[i] != 0 { continue; }
        let cur = readings[i];
        if !industry_energy_core::valid_meter_val(cur, rollover) {
            return EnergyTotal { ok: false, rc: 1, .. };
        }
        if has_prev {
            let delta = if cur >= prev { cur - prev } else { rollover - prev + cur };
            total += delta;
            ivs += 1;
        }
        prev = cur;
        has_prev = true;
    }
    if ivs == 0 {
        return EnergyTotal { ok: false, rc: 2, .. };
    }
    return EnergyTotal { ok: true, rc: 0, consumed: total, valid_intervals: ivs };
}
