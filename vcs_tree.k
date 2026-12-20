namespace vcs_tree;

import std;
import .internal.core;

struct TreeEntry {
    ok:      bool = false,
    rc:      i64  = 0,
    is_dir:  bool = false,
    is_exec: bool = false,
}

fn tree_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_git_tree_mode"; }
    if rc == 2 { return "unsafe_tree_entry_name"; }
    return "unknown_error";
}

fn walk_tree(mode: i64, name: const u8[:]) -> TreeEntry {
    if !core::valid_mode(mode) {
        return TreeEntry { ok: false, rc: 1, .. };
    }
    if !core::safe_entry_name(name) {
        return TreeEntry { ok: false, rc: 2, .. };
    }
    return TreeEntry { ok: true, rc: 0, is_dir: mode == 40000, is_exec: mode == 100755 };
}
