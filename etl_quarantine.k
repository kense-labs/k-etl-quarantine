namespace etl_quarantine;

import std;
import .internal.etl_quarantine_core;

struct Quarantine {
    cap:     i64    = 4,
    len:     i64    = 0,
    row_off: i64[8] = [0; 8],
    reasons: i64[8] = [0; 8],
}

struct RejectStatus {
    ok:          bool = false,
    rc:          i64  = 0,
    quarantined: i64  = 0,
}

inline fn quarantine_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid row offset or reason code"; }
    return "quarantine dead-letter queue full";
}

inline fn reject_row(q: Quarantine&, row_off: i64, reason: i64) -> RejectStatus {
    if row_off < 0 || !etl_quarantine_core::valid_reason(reason) || q.cap <= 0 || q.cap > 8 {
        return RejectStatus { ok: false, rc: 1, quarantined: q.len };
    }
    if q.len >= q.cap {
        return RejectStatus { ok: false, rc: 2, quarantined: q.len };
    }
    q.row_off[(q.len) & 7] = row_off;
    q.reasons[(q.len) & 7] = reason;
    q.len += 1;
    return RejectStatus { ok: true, rc: 0, quarantined: q.len };
}
