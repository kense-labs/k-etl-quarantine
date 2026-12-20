import std;
import etl_quarantine from "..";

fn main() {
    var q = etl_quarantine::Quarantine { cap: 2, .. };
    let r1 = etl_quarantine::reject_row(q, 4, 2);
    let r2 = etl_quarantine::reject_row(q, 9, 3);
    assert(r1.ok && r2.ok && q.len == 2 && q.row_off[1] == 9);

    let full = etl_quarantine::reject_row(q, 12, 1);
    assert(!full.ok && full.rc == 2 && q.len == 2);
    assert(etl_quarantine::quarantine_diagnostic(full.rc) == "quarantine dead-letter queue full");
    print("E2E OK");
}
