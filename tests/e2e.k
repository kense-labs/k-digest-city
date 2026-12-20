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
    print("E2E OK");
}
