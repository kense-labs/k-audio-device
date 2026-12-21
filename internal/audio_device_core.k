namespace audio_device_core;

import std;

inline fn count_matching(dir: i64, req_ch: i64, req_sr: i64) -> i64 {
    var cnt: i64 = 0;
    if dir == 0 && req_ch <= 2 && (req_sr == 44100 || req_sr == 48000) { cnt += 2; }
    if dir == 1 && req_ch <= 8 && (req_sr == 44100 || req_sr == 48000 || req_sr == 96000) { cnt += 3; }
    return cnt;
}
