namespace vcs_tree_core;

import std;

inline fn valid_mode(m: i64) -> bool {
    return m == 100644 || m == 100755 || m == 40000 || m == 120000;
}

inline fn safe_entry_name(name: const u8[:]) -> bool {
    if name.len == 0 || name == "." || name == ".." || name == ".git" { return false; }
    for i in 0..name.len {
        if name[i] == 47 || name[i] == 0 { return false; }
    }
    return true;
}
