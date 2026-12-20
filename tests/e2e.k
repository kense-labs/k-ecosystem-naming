import std;
import ecosystem_naming from "..";

fn main() {
    let ok = ecosystem_naming::check_name("k-geo-h3", "k-geo-s2", "k-geo-wkt");
    assert(ok.ok && ok.length == 8);

    let col = ecosystem_naming::check_name("k-geo-wkt", "k-geo-s2", "k-geo-wkt");
    assert(!col.ok && col.rc == 2);
    assert(ecosystem_naming::naming_diagnostic(col.rc) == "package_name_collision_rejected");

    let e1 = ecosystem_naming::check_name("BAD NAME", "k-geo-s2", "k-geo-wkt");
    assert(!e1.ok && e1.rc == 1);
    assert(ecosystem_naming::naming_diagnostic(0) == "ok");
    assert(ecosystem_naming::naming_diagnostic(1) == "invalid_k_package_naming_format");
    print("E2E OK");
}
