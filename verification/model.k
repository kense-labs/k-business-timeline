import std;
import business_timeline from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var tl = business_timeline::Timeline { .. };
    business_timeline::append_event(tl, 1, 10);
    business_timeline::append_event(tl, 2, 20);
    var idx: i64 = 0;
    let fs: const i64[4] = [-1, 10, 15, 25];
    let ts: const i64[4] = [5, 10, 20, 30];
    for fi in 0..4 {
        for ti in 0..4 {
            let exp = fs[fi] >= 0 && fs[fi] <= ts[ti];
            let r = business_timeline::list_events(tl, fs[fi], ts[ti]);
            var wc: i64 = 0;
            if exp {
                if 10 >= fs[fi] && 10 <= ts[ti] { wc += 1; }
                if 20 >= fs[fi] && 20 <= ts[ti] { wc += 1; }
            }
            let post = if exp { r.rc == 0 && r.matched_count == wc } else { r.rc == 1 };
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
}
