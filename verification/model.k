import std;
import industry_energy from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let r0s: const i64[2] = [100, 950];
    let r1s: const i64[4] = [-1, 50, 200, 1000];
    let q1s: const i64[2] = [0, 1];
    for a in 0..2 {
        for b in 0..4 {
            for c in 0..2 {
                let rs: const i64[2] = [r0s[a], r1s[b]];
                let qs: const i64[2] = [0, q1s[c]];
                let v1_ok = r1s[b] >= 0 && r1s[b] < 1000;
                let exp = q1s[c] == 0 && v1_ok;
                let r = industry_energy::sum_readings(rs[..], qs[..], 2, 1000);
                let wdel = if r1s[b] >= r0s[a] { r1s[b] - r0s[a] } else { 1000 - r0s[a] + r1s[b] };
                let post = if exp { r.rc == 0 && r.consumed == wdel && r.valid_intervals == 1 } else { r.rc > 0 };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
