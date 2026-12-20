import std;
import os_systemd from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let names = ["a.service", "b.socket", "c.timer", "bad.conf", ".service"];
    for pres in 0..2 {
        for ni in 0..5 {
            for ac in 0..4 {
                let exp = pres == 1 && ni <= 2 && ac >= 1 && ac <= 3;
                let r = os_systemd::read_unit(pres == 1, names[ni], ac);
                let post = if exp { r.rc == 0 && r.active_code == ac && r.name_len > 0 } else { r.rc > 0 };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
