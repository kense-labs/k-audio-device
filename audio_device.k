namespace audio_device;

import std;
import .internal.audio_device_core;

struct DeviceQuery {
    direction:   i64 = 1,
    sample_rate: i64 = 48000,
    channels:    i64 = 2,
}

struct DeviceList {
    ok:            bool = false,
    rc:            i64  = 0,
    matched_count: i64  = 0,
    default_id:    i64  = -1,
}

inline fn device_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_device_direction"; }
    if rc == 2 { return "invalid_audio_format_query"; }
    if rc == 3 { return "no_matching_audio_device"; }
    return "unknown_error";
}

inline fn list_devices(req: DeviceQuery&) -> DeviceList {
    if req.direction != 0 && req.direction != 1 {
        return DeviceList { ok: false, rc: 1, .. };
    }
    if req.channels <= 0 || req.channels > 8 {
        return DeviceList { ok: false, rc: 2, .. };
    }
    if req.sample_rate <= 0 {
        return DeviceList { ok: false, rc: 2, .. };
    }
    let cnt = audio_device_core::count_matching(req.direction, req.channels, req.sample_rate);
    if cnt == 0 {
        return DeviceList { ok: false, rc: 3, .. };
    }
    return DeviceList { ok: true, rc: 0, matched_count: cnt, default_id: req.direction * 10 + 1 };
}
