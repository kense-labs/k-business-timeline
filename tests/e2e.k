import std;
import business_timeline from "..";

fn main() {
    var tl = business_timeline::Timeline { .. };
    assert(business_timeline::append_event(tl, 1, 100));
    assert(!business_timeline::append_event(tl, 1, 100)); // duplicate ignored
    assert(business_timeline::append_event(tl, 2, 200));
    let v = business_timeline::list_events(tl, 100, 200);
    assert(v.ok && v.matched_count == 2 && v.latest_eid == 2);

    let bad = business_timeline::list_events(tl, 200, 100);
    assert(!bad.ok && bad.rc == 1);
    assert(business_timeline::timeline_diagnostic(bad.rc) == "inverted_timeline_query_window");
    print("E2E OK");
}
