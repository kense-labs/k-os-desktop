import std;
import os_desktop from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let scales = [25, 100, 200];
    for sk in 0..6 {
        for si in 0..3 {
            for rg in 0..2 {
                let sc = scales[si];
                let exp = sk >= 0 && sk <= 4 && sc >= 50 && sc <= 400 && !(rg == 1 && sk == 0);
                let r = os_desktop::desktop_info(sk, sc, rg == 1);
                let post = if exp { r.rc == 0 && r.has_gui == (sk > 0) && r.scale_pct == sc } else { r.rc > 0 };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
