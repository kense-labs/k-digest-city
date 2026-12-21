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

// mode: 0 = unseeded City64, 1 = seeded City64
inline fn fingerprint_bytes(data: const u8[:], mode: i64, seed: u64, out: CityDigest&) -> i64 {
    out = CityDigest { .. };
    if mode != 0 && mode != 1 {
        return 1;
    }
    var h = digest_city_core::city_hash64(data);
    if mode == 1 {
        h = digest_city_core::hash_len16(h, seed, digest_city_core::K2);
    }
    out = CityDigest { hash: h, bytes_seen: data.len };
    return 0;
}
