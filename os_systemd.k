namespace os_systemd;

import std;
import .internal.os_systemd_core;

struct UnitStatus {
    ok:          bool = false,
    rc:          i64  = 0,
    active_code: i64  = 0, // 1=active, 2=inactive, 3=failed
    name_len:    i64  = 0,
}

inline fn systemd_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "systemd not running on this host"; }
    if rc == 2 { return "invalid systemd unit name suffix"; }
    return "invalid unit active state code";
}

inline fn read_unit(systemd_present: bool, unit_name: const u8[:], active_code: i64) -> UnitStatus {
    if !systemd_present {
        return UnitStatus { ok: false, rc: 1, .. };
    }
    if !os_systemd_core::has_unit_suffix(unit_name) {
        return UnitStatus { ok: false, rc: 2, .. };
    }
    if active_code < 1 || active_code > 3 {
        return UnitStatus { ok: false, rc: 3, .. };
    }
    return UnitStatus { ok: true, rc: 0, active_code: active_code, name_len: unit_name.len };
}
