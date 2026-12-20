import std;
import vcs_tree from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    let modes: i64[5] = [100644, 100755, 40000, 120000, 100600];
    var idx: i64 = 0;
    for mi in 0..5 {
        for ni in 0..4 {
            let m = modes[mi];
            let nm = if ni == 0 { "main.k" } else if ni == 1 { ".git" } else if ni == 2 { "a/b" } else { ".." };
            let exp = mi < 4 && ni == 0;
            let r = vcs_tree::walk_tree(m, nm);
            let post = if exp {
                r.rc == 0 && r.is_dir == (m == 40000) && r.is_exec == (m == 100755)
            } else {
                r.rc > 0
            };
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
}
