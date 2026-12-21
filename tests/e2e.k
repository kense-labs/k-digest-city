import std;
import digest_city from "..";

fn main() {
    var d1 = digest_city::CityDigest { .. };
    var d2 = digest_city::CityDigest { .. };
    assert(digest_city::fingerprint_bytes("abc", 0, 0, d1) == 0 && d1.hash != 0);
    assert(digest_city::fingerprint_bytes("abd", 0, 0, d2) == 0 && d2.hash != d1.hash);

    var ds = digest_city::CityDigest { .. };
    assert(digest_city::fingerprint_bytes("abc", 1, 42, ds) == 0 && ds.hash != d1.hash);

    let rc_bad = digest_city::fingerprint_bytes("abc", 2, 0, d1);
    assert(rc_bad == 1 && digest_city::city_diagnostic(rc_bad) == "unsupported_mode");

    // Empty input and >8-byte multi-word input with tail bytes
    var d0 = digest_city::CityDigest { .. };
    var dlong = digest_city::CityDigest { .. };
    assert(digest_city::fingerprint_bytes("", 0, 0, d0) == 0 && d0.hash != 0);
    assert(digest_city::fingerprint_bytes("0123456789abcdefXYZ", 0, 0, dlong) == 0 && dlong.hash != d0.hash);

    assert(digest_city::hash64("abc") != 0 && digest_city::hash64_seeded("abc", 42) == ds.hash);
    assert(digest_city::hash64_with_seeds("abc", 1, 2) != digest_city::hash64("abc"));
    assert(digest_city::hash32("abc") != digest_city::hash32("abd"));
    var hx = str("");
    assert(digest_city::hex_digest("abc", 0, 0, hx) == 0 && hx.len == 16);
    assert(digest_city::hex_digest("abc", 9, 0, hx) == 1);
    print("E2E OK");
}
