namespace schema_docs_core;

import std;

fn has_pipe(s: const u8[:]) -> bool {
    return find(s, "|") >= 0 || find(s, "\n") >= 0;
}
