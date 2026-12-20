namespace digest_city_core;

import std;

let K0: u64 = 0xc3a5c85c97cb3127;
let K1: u64 = 0xb492b66fbe98f273;
let K2: u64 = 0x9ae16a3b2f90404f;

fn shift_mix(v: u64) -> u64 {
    return v ^ (v >> 47);
}

fn hash_len16(u: u64, v: u64, mul: u64) -> u64 {
    var a = (u ^ v) * mul;
    a ^= (a >> 47);
    var b = (v ^ a) * mul;
    b ^= (b >> 47);
    b *= mul;
    return b;
}

fn fetch64_le(s: const u8[:], off: i64) -> u64 {
    var v: u64 = 0;
    for i in 8 {
        v |= (s[off + i] as u64) << (8 * i);
    }
    return v;
}

fn city_hash64(s: const u8[:]) -> u64 {
    let mul = K2 + (s.len as u64) * 2;
    if s.len == 0 {
        return K2;
    }
    if s.len <= 8 {
        var acc: u64 = K2;
        for i in s.len {
            acc = (acc ^ (s[i] as u64)) * K1;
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
        h = (h ^ (s[off] as u64)) * K1;
        h = shift_mix(h);
        off += 1;
    }
    return hash_len16(h, K2, mul);
}
