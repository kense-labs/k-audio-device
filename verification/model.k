import std;
import audio_device from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let chs: i64[4] = [0, 2, 4, 10];
    for dir in 0..3 {
        for ci in 0..4 {
            let ch = chs[ci];
            var q = audio_device::DeviceQuery { direction: dir, sample_rate: 48000, channels: ch };
            let res = audio_device::list_devices(q);
            let exp = (dir == 0 && ch == 2) || (dir == 1 && (ch == 2 || ch == 4));
            let post = if exp {
                res.rc == 0 && res.matched_count > 0 && res.default_id > 0
            } else {
                res.rc > 0 && res.matched_count == 0
            };
            law(idx, exp, res.ok, post);
            idx += 1;
        }
    }
}
