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

    assert(schema_docs::render_docs("", flds, out) == 1);
    assert(schema_docs::render_docs("Bad|Title", flds, out) == 1);
    let empty_f: schema_docs::DocField[1] = [schema_docs::DocField { name: "", ftype: "i64", required: true }];
    assert(schema_docs::render_docs("Order", empty_f, out) == 2);
    let big: schema_docs::DocField[10] = [
        schema_docs::DocField { name: "documented_field_name01", ftype: "const_string_01", required: true },
        schema_docs::DocField { name: "documented_field_name02", ftype: "const_string_02", required: true },
        schema_docs::DocField { name: "documented_field_name03", ftype: "const_string_03", required: true },
        schema_docs::DocField { name: "documented_field_name04", ftype: "const_string_04", required: true },
        schema_docs::DocField { name: "documented_field_name05", ftype: "const_string_05", required: true },
        schema_docs::DocField { name: "documented_field_name06", ftype: "const_string_06", required: true },
        schema_docs::DocField { name: "documented_field_name07", ftype: "const_string_07", required: true },
        schema_docs::DocField { name: "documented_field_name08", ftype: "const_string_08", required: true },
        schema_docs::DocField { name: "documented_field_name09", ftype: "const_string_09", required: true },
        schema_docs::DocField { name: "documented_field_name10", ftype: "const_string_10", required: true },
    ];
    assert(schema_docs::render_docs("LargeOrder", big, out) == 3);
    assert(schema_docs::docs_diagnostic(3) == "output_overflow");
    print("E2E OK");
}
