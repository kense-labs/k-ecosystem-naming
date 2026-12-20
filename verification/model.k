import std;
import ecosystem_naming from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    let names: const u8[:][16] = [
        "k-geo-h3",
        "k-iot-ota",
        "k-geo-s2",
        "k-geo-wkt",
        "geo-h3",
        "k-geo",
        "k-Geo-h3",
        "k-geo-h3-",
        "k--geo-h3",
        "k-geo_h3",
        "",
        "k-a-b",
        "k-data-v2",
        "k-sys-mem",
        "k-1-2",
        "k-a-",
    ];
    let exps: const bool[16] = [
        true, true, false, false,
        false, false, false, false, false, false, false,
        true, true, true, true, false,
    ];
    for i in 0..16 {
        let r = ecosystem_naming::check_name(names[i], "k-geo-s2", "k-geo-wkt");
        let post = if exps[i] { r.rc == 0 && r.length == names[i].len } else { r.rc > 0 };
        law(i, exps[i], r.ok, post);
    }
}
