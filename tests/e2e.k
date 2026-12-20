import std;
import schema_docs from "..";

fn main() {
    let flds: schema_docs::DocField[2] = [
        schema_docs::DocField { name: "id", ftype: "i64", required: true },
        schema_docs::DocField { name: "memo", ftype: "str", required: false },
    ];
    var out = schema_docs::DocsOut { .. };
    assert(schema_docs::render_docs("Order", flds, out) == 0 && out.rows == 2);
    assert(starts_with(out.markdown[..], "# Order\n| Field | Type | Required |"));

    let bad: schema_docs::DocField[1] = [schema_docs::DocField { name: "a|b", ftype: "i64", required: true }];
    let rc_b = schema_docs::render_docs("Order", bad, out);
    assert(rc_b == 2 && schema_docs::docs_diagnostic(rc_b) == "unescaped_table_delimiter");
    print("E2E OK");
}
