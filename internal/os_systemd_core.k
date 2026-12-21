namespace os_systemd_core;

import std;

inline fn has_unit_suffix(name: const u8[:]) -> bool {
    if name.len > 8 && name[name.len - 8..name.len] == ".service" { return true; }
    if name.len > 7 && name[name.len - 7..name.len] == ".socket" { return true; }
    if name.len > 6 && name[name.len - 6..name.len] == ".timer" { return true; }
    return false;
}
