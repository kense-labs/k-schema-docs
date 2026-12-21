namespace schema_docs_core;

import std;

inline fn _k_find1(s: const u8[:], c: u8) -> i64 {
    for i in s.len { if s[i] == c { return i; } }
    return -1;
}
inline fn has_pipe(s: const u8[:]) -> bool {
    return _k_find1(s, 124) >= 0 || _k_find1(s, 10) >= 0;
}
