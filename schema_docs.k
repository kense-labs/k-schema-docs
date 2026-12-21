namespace schema_docs;

import std;
import .internal.schema_docs_core;

struct DocField {
    name:     u8[..23] = "",
    ftype:    u8[..15] = "",
    required: bool     = false,
}

struct DocsOut {
    markdown: u8[..511] = "",
    rows:     i64       = 0,
}

inline fn docs_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_title"; }
    if rc == 2 { return "unescaped_table_delimiter"; }
    return "output_overflow";
}

inline fn render_docs(title: const u8[:], fields: const DocField[:], out: DocsOut&) -> i64 {
    out = DocsOut { .. };
    if title.len == 0 || schema_docs_core::has_pipe(title) {
        return 1;
    }
    var buf = str("# ");
    buf.append(title);
    buf.append("\n| Field | Type | Required |\n| --- | --- | --- |\n");
    for i in fields.len {
        let f = fields[i];
        if f.name.len == 0 || f.ftype.len == 0 {
            return 2;
        }
        if schema_docs_core::has_pipe(f.name[..]) || schema_docs_core::has_pipe(f.ftype[..]) {
            return 2;
        }
        buf.append("| ");
        buf.append(f.name[..]);
        buf.append(" | ");
        buf.append(f.ftype[..]);
        buf.append(if f.required { " | yes |\n" } else { " | no |\n" });
    }
    if buf.len > 511 {
        return 3;
    }
    out = DocsOut { markdown: buf[..], rows: fields.len };
    return 0;
}
