import std;
import os_desktop from "..";

fn main() {
    let q = os_desktop::desktop_info(3, 200, true);
    assert(q.ok && q.has_gui && q.scale_pct == 200);
    let hl_ok = os_desktop::desktop_info(0, 100, false);
    assert(hl_ok.ok && !hl_ok.has_gui);

    let hl_fail = os_desktop::desktop_info(0, 100, true);
    assert(!hl_fail.ok && hl_fail.rc == 2);
    assert(os_desktop::desktop_diagnostic(hl_fail.rc) == "GUI desktop environment unavailable in headless session");
    let e1 = os_desktop::desktop_info(99, 100, false);
    assert(!e1.ok && e1.rc == 1);
    print("E2E OK");
}
