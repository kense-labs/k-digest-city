namespace digest_city;

import std;
import .internal.digest_city_core;

struct CityDigest {
    hash:       u64 = 0,
    bytes_seen: i64 = 0,
}

inline fn city_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    return "unsupported_mode";
}

inline fn hash64(data: const u8[:]) -> u64 {
    return digest_city_core::city_hash64(data);
}

inline fn hash64_seeded(data: const u8[:], seed: u64) -> u64 {
    return digest_city_core::hash_len16(digest_city_core::city_hash64(data), seed, digest_city_core::K2);
}

inline fn hash64_with_seeds(data: const u8[:], seed0: u64, seed1: u64) -> u64 {
    return digest_city_core::hash_len16(digest_city_core::city_hash64(data) - seed0, seed1, digest_city_core::K2);
}

inline fn hash32(data: const u8[:]) -> u32 {
    let h = digest_city_core::city_hash64(data);
    return ((h ^ (h >> 32)) & 0xffffffff) as! u32;
}

// mode: 0 = unseeded City64, 1 = seeded City64
inline fn fingerprint_bytes(data: const u8[:], mode: i64, seed: u64, out: CityDigest&) -> i64 {
    if mode != 0 && mode != 1 {
        out = CityDigest { .. };
        return 1;
    }
    var h = digest_city_core::city_hash64(data);
    if mode == 1 {
        h = digest_city_core::hash_len16(h, seed, digest_city_core::K2);
    }
    out = CityDigest { hash: h, bytes_seen: data.len };
    return 0;
}

inline fn hex_digest(data: const u8[:], mode: i64, seed: u64, out: u8[>..]&) -> i64 {
    var d = CityDigest { .. };
    let rc = fingerprint_bytes(data, mode, seed, d);
    if rc != 0 { return rc; }
    let hex = "0123456789abcdef";
    var buf: u8[16] = [0; 16];
    let h = d.hash;
    for i in 16 {
        buf[15 - i] = hex[((h >> (i * 4)) & 15) as i64];
    }
    out.append(buf[..]);
    return 0;
}
