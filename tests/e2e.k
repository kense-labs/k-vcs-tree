import std;
import vcs_tree from "..";

fn main() {
    let f = vcs_tree::walk_tree(100755, "run.sh");
    assert(f.ok && !f.is_dir && f.is_exec);
    let d = vcs_tree::walk_tree(40000, "src");
    assert(d.ok && d.is_dir && !d.is_exec);

    let bad = vcs_tree::walk_tree(100644, ".git");
    assert(!bad.ok && bad.rc == 2);
    assert(vcs_tree::tree_diagnostic(bad.rc) == "unsafe_tree_entry_name");
    print("E2E OK");
}
