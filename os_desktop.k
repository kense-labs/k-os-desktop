namespace os_desktop;

import std;
import .internal.os_desktop_core;

struct DesktopSnapshot {
    ok:           bool = false,
    rc:           i64  = 0,
    session_kind: i64  = 0,
    has_gui:      bool = false,
    scale_pct:    i64  = 100,
}

inline fn desktop_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "unknown desktop session or invalid scale"; }
    return "GUI desktop environment unavailable in headless session";
}

inline fn desktop_info(session_kind: i64, scale_pct: i64, require_gui: bool) -> DesktopSnapshot {
    if !os_desktop_core::valid_session(session_kind) || scale_pct < 50 || scale_pct > 400 {
        return DesktopSnapshot { ok: false, rc: 1, .. };
    }
    if require_gui && session_kind == 0 {
        return DesktopSnapshot { ok: false, rc: 2, .. };
    }
    return DesktopSnapshot {
        ok:           true,
        rc:           0,
        session_kind: session_kind,
        has_gui:      session_kind > 0,
        scale_pct:    scale_pct,
    };
}
