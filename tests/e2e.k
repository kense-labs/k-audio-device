import std;
import audio_device from "..";

fn main() {
    var q = audio_device::DeviceQuery { direction: 1, sample_rate: 48000, channels: 2 };
    let r = audio_device::list_devices(q);
    assert(r.ok && r.matched_count == 3 && r.default_id == 11);

    var bad = audio_device::DeviceQuery { direction: 1, sample_rate: 48000, channels: 10 };
    let e = audio_device::list_devices(bad);
    assert(!e.ok && e.rc == 2);
    assert(audio_device::device_diagnostic(e.rc) == "invalid_audio_format_query");
    assert(audio_device::device_diagnostic(0) == "ok");
    assert(audio_device::device_diagnostic(1) == "invalid_device_direction");
    assert(audio_device::device_diagnostic(2) == "invalid_audio_format_query");
    assert(audio_device::device_diagnostic(3) == "no_matching_audio_device");
    assert(audio_device::device_diagnostic(99) == "unknown_error");
    var cov_s_1 = audio_device::DeviceQuery { direction: 1, sample_rate: 0, channels: 2 };
    let cov_r_1 = audio_device::list_devices(cov_s_1);
    assert(!cov_r_1.ok && cov_r_1.rc == 2);
    var cov_bd = audio_device::DeviceQuery { direction: 9, sample_rate: 48000, channels: 2 };
    let cov_e1 = audio_device::list_devices(cov_bd);
    assert(!cov_e1.ok && cov_e1.rc == 1);
    var cov_nm = audio_device::DeviceQuery { direction: 0, sample_rate: 96000, channels: 2 };
    let cov_e3 = audio_device::list_devices(cov_nm);
    assert(!cov_e3.ok && cov_e3.rc == 3);
    print("E2E OK");
}
