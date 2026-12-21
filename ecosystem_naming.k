namespace ecosystem_naming;

import std;
import .internal.ecosystem_naming_core;

struct NameCheck {
    ok:     bool = false,
    rc:     i64  = 0,
    length: i64  = 0,
}

inline fn naming_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_k_package_naming_format"; }
    return "package_name_collision_rejected";
}

inline fn check_name(name: const u8[:], existing_a: const u8[:], existing_b: const u8[:]) -> NameCheck {
    if !ecosystem_naming_core::valid_pkg_chars(name) {
        return NameCheck { ok: false, rc: 1, .. };
    }
    if name == existing_a || name == existing_b {
        return NameCheck { ok: false, rc: 2, .. };
    }
    return NameCheck { ok: true, rc: 0, length: name.len };
}
