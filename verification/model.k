import std;
import etl_quarantine from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for cap in 1..4 {
        for used in 0..4 {
            if used > cap { continue; }
            for reason in 0..3 {
                var q = etl_quarantine::Quarantine { cap: cap, len: used, .. };
                let exp = reason >= 1 && used < cap;
                let r = etl_quarantine::reject_row(q, 5, reason);
                let post = if exp {
                    r.rc == 0 && r.quarantined == (used + 1) && q.len == (used + 1)
                } else {
                    r.rc > 0 && q.len == used
                };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
