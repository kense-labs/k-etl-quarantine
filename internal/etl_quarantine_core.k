namespace etl_quarantine_core;

import std;

inline fn valid_reason(reason: i64) -> bool {
    return reason >= 1 && reason <= 10;
}
