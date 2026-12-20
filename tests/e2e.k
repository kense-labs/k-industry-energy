import std;
import industry_energy from "..";

fn main() {
    // Rollover at 1000: 950 -> (missing) -> 50 => consumed = 100
    let rs: const i64[3] = [950, 0, 50];
    let qs: const i64[3] = [0, 1, 0];
    let r = industry_energy::sum_readings(rs[..], qs[..], 3, 1000);
    assert(r.ok && r.consumed == 100 && r.valid_intervals == 1);

    let bad_q: const i64[2] = [1, 1];
    let bad = industry_energy::sum_readings(rs[..], bad_q[..], 2, 1000);
    assert(!bad.ok && bad.rc == 2);
    assert(industry_energy::energy_diagnostic(bad.rc) == "insufficient_valid_meter_readings");

    let b1a = industry_energy::sum_readings(rs[..], qs[..], 1, 1000);
    assert(!b1a.ok && b1a.rc == 1);
    let bad_r: const i64[2] = [-1, 50];
    let ok_q:  const i64[2] = [0, 0];
    let b1b = industry_energy::sum_readings(bad_r[..], ok_q[..], 2, 1000);
    assert(!b1b.ok && b1b.rc == 1);
    assert(industry_energy::energy_diagnostic(0) == "ok");
    assert(industry_energy::energy_diagnostic(1) == "invalid_meter_configuration_or_value");
    print("E2E OK");
}
