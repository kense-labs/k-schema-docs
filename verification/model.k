import std;
import schema_docs from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for title_ok in 2 {
        for fname_pipe in 2 {
            for ftype_pipe in 2 {
                for req in 2 {
                    let title = if title_ok == 1 { "User" } else { "" };
                    let fn_ = if fname_pipe == 1 { "bad|k" } else { "id" };
                    let ft = if ftype_pipe == 1 { "a|b" } else { "i64" };
                    let flds: schema_docs::DocField[1] = [schema_docs::DocField { name: fn_, ftype: ft, required: req == 1 }];
                    let expected = title_ok == 1 && fname_pipe == 0 && ftype_pipe == 0;
                    var out = schema_docs::DocsOut { .. };
                    let rc = schema_docs::render_docs(title, flds, out);
                    let actual = rc == 0;
                    let post = if expected {
                        out.rows == 1 && find(out.markdown[..], if req == 1 { "| yes |" } else { "| no |" }) > 0
                    } else {
                        out.rows == 0 && rc != 0
                    };
                    law(idx, expected, actual, post);
                    idx += 1;
                }
            }
        }
    }
}
