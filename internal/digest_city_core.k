namespace digest_city_core;

import std;

let K0: u64 = 0xc3a5c85c97cb3127;
let K1: u64 = 0xb492b66fbe98f273;
let K2: u64 = 0x9ae16a3b2f90404f;

inline fn shift_mix(v: u64) -> u64 {
    return v ^ (v >> 47);
}

inline fn hash_len16(u: u64, v: u64, mul: u64) -> u64 {
    var a = (u ^ v) * mul;
    a ^= (a >> 47);
    var b = (v ^ a) * mul;
    b ^= (b >> 47);
    b *= mul;
    return b;
}

inline fn fetch64_le(s: const u8[:], off: i64) -> u64 {
    return (s[off] as u64)
        | ((s[off + 1] as u64) << 8)
        | ((s[off + 2] as u64) << 16)
        | ((s[off + 3] as u64) << 24)
        | ((s[off + 4] as u64) << 32)
        | ((s[off + 5] as u64) << 40)
        | ((s[off + 6] as u64) << 48)
        | ((s[off + 7] as u64) << 56);
}

inline fn city_hash64(s: const u8[:]) -> u64 {
    let mul = K2 + (s.len as u64) * 2;
    if s.len == 0 {
        return K2;
    }
    if s.len <= 8 {
        var acc: u64 = K2;
        for i in s.len {
            acc = (acc ^ s[i]) * K1;
            acc = shift_mix(acc);
        }
        return hash_len16(acc, mul, K0);
    }
    var h = K0 ^ mul;
    var off: i64 = 0;
    while off + 8 <= s.len {
        let w = fetch64_le(s, off);
        h = hash_len16(h, w, mul);
        off += 8;
    }
    while off < s.len {
        h = (h ^ s[off]) * K1;
        h = shift_mix(h);
        off += 1;
    }
    return hash_len16(h, K2, mul);
}
