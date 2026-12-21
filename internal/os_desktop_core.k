namespace os_desktop_core;

import std;

// 0=headless, 1=wayland, 2=x11, 3=quartz, 4=win32
inline fn valid_session(kind: i64) -> bool {
    return kind >= 0 && kind <= 4;
}
