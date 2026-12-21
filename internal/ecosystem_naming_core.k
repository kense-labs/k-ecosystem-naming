namespace ecosystem_naming_core;

import std;

inline fn valid_pkg_chars(s: const u8[:]) -> bool {
    if s.len < 5 || s[0] != 107 || s[1] != 45 { return false; } // must start with "k-"
    var dashes: i64 = 0;
    for i in 0..s.len {
        let c = s[i];
        let low = c >= 97 && c <= 122;
        let dig = c >= 48 && c <= 57;
        if c == 45 {
            if i == s.len - 1 || (i > 0 && s[i - 1] == 45) { return false; }
            dashes += 1;
        } else if !low && !dig {
            return false;
        }
    }
    return dashes >= 2;
}
