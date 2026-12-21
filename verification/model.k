import std;
import digest_city from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for mode in 0..4 {
        for len_i in 4 {
            for seed_i in 2 {
                let s = if len_i == 0 { "" } else if len_i == 1 { "abc" } else if len_i == 2 { "01234567" } else { "0123456789abcdef!" };
                let seed: u64 = if seed_i == 0 { 0 } else { 99 };
                let expected = mode == 0 || mode == 1;
                var d1 = digest_city::CityDigest { .. };
                var d2 = digest_city::CityDigest { .. };
                let rc1 = digest_city::fingerprint_bytes(s, mode, seed, d1);
                let rc2 = digest_city::fingerprint_bytes(s, mode, seed, d2);
                let actual = rc1 == 0;
                let post = if expected {
                    rc2 == 0 && d1.hash == d2.hash && d1.bytes_seen == s.len
                } else {
                    d1.hash == 0 && rc1 != 0
                };
                law(idx, expected, actual, post);
                idx += 1;
            }
        }
    }
    let h0 = digest_city::hash64("abc");
    let hs = digest_city::hash64_seeded("abc", 42);
    let h2 = digest_city::hash64_with_seeds("abc", 1, 2);
    let h32 = digest_city::hash32("abc");
    var hx = str("");
    let hrc = digest_city::hex_digest("abc", 0, 0, hx);
    law(idx, true, hrc == 0, h0 != 0 && hs != h0 && h2 != h0 && h32 != 0 && hx.len == 16);
}
