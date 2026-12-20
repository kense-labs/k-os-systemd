import std;
import os_systemd from "..";

fn main() {
    let r = os_systemd::read_unit(true, "kchat.service", 1);
    assert(r.ok && r.active_code == 1 && r.name_len == 13);

    let bad = os_systemd::read_unit(true, "kchat.txt", 1);
    assert(!bad.ok && bad.rc == 2);
    assert(os_systemd::systemd_diagnostic(bad.rc) == "invalid systemd unit name suffix");

    assert(!os_systemd::read_unit(false, "kchat.service", 1).ok);
    print("E2E OK");
}
