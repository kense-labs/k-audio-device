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
    print("E2E OK");
}
