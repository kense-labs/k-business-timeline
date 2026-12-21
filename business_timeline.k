namespace business_timeline;

import std;
import .internal.business_timeline_core;

struct Timeline {
    count: i64     = 0,
    eids:  i64[16] = [0; 16],
    ts:    i64[16] = [0; 16],
}

struct TimelineView {
    ok:            bool = false,
    rc:            i64  = 0,
    matched_count: i64  = 0,
    latest_eid:    i64  = -1,
}

inline fn timeline_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    return "inverted_timeline_query_window";
}

inline fn append_event(tl: Timeline&, eid: i64, ts: i64) -> bool {
    if eid <= 0 || ts < 0 || tl.count >= 16 { return false; }
    if business_timeline_core::has_ev(tl.eids[..], tl.count, eid) { return false; }
    let i = tl.count;
    let ii = i & 15;
    tl.eids[ii] = eid; tl.ts[ii] = ts;
    tl.count = i + 1;
    return true;
}

inline fn list_events(tl: Timeline&, t_from: i64, t_to: i64) -> TimelineView {
    if t_from > t_to || t_from < 0 {
        return TimelineView { ok: false, rc: 1, .. };
    }
    var cnt:     i64 = 0;
    var best_t:  i64 = -1;
    var best_id: i64 = -1;
    for i in 0..16 {
        if i >= tl.count { break; }
        if tl.ts[i] >= t_from && tl.ts[i] <= t_to {
            cnt += 1;
            if tl.ts[i] >= best_t { best_t = tl.ts[i]; best_id = tl.eids[i]; }
        }
    }
    return TimelineView { ok: true, rc: 0, matched_count: cnt, latest_eid: best_id };
}
