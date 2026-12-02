"""Check the signed repack for advertising payloads and both IL2CPP patches."""
import argparse
import struct
from zipfile import ZipFile

AD_CLASSES = (
    "com/applovin/", "com/chartboost/", "com/inmobi/", "com/ironsource/",
    "com/google/ads/", "com/google/android/gms/ads/",
    "com/google/android/gms/internal/ads/", "com/google/android/gms/ads_base/",
    "com/google/android/gms/internal/consent_sdk/", "com/google/android/ump/",
    "com/google/android/exoplayer2/", "com/facebook/ads/", "com/vungle/",
    "com/bytedance/", "com/bykv/", "com/com/bytedance/", "com/apm/insight/",
    "com/mbridge/", "com/iab/omid/", "com/unity3d/ads/", "com/unity3d/scar/",
    "com/unity3d/services/", "com/unity3d/splash/", "ms/bd/o/",
    "com/unity3d/player/AppLovinMaxSDK",
)

NATIVE_REWARD = {
    "arm64-v8a": (0x1002148, "e10200b4f37bbfa9f30301aa"),
    "armeabi-v7a": (0xE9042C, "000051e31eff2f0110402de9"),
}

def is_ad_class(name):
    return name.startswith(AD_CLASSES) and not name.startswith(
        "com/google/android/gms/ads/identifier/"
    )


def class_names(data):
    string_offsets = struct.unpack_from("<I", data, 60)[0]
    type_offsets = struct.unpack_from("<I", data, 68)[0]
    count, classes = struct.unpack_from("<II", data, 96)
    for i in range(count):
        type_id = struct.unpack_from("<I", data, classes + 32 * i)[0]
        string_id = struct.unpack_from("<I", data, type_offsets + 4 * type_id)[0]
        offset = struct.unpack_from("<I", data, string_offsets + 4 * string_id)[0]
        while data[offset] & 128:
            offset += 1
        start = offset + 2
        yield data[start:data.index(0, start)].decode("ascii", "replace")


def verify(path):
    issues = []
    with ZipFile(path) as apk:
        names = apk.namelist()
        for name in names:
            if name.endswith(".dex"):
                found = [cls for cls in class_names(apk.read(name)) if is_ad_class(cls)]
                if found:
                    issues.append(f"{name}: {len(found)} advertising classes, including {found[0]}")
            if name.split("/")[-1] in {
                "audience_network.dex", "assets.dex", "dynamic_default.json", "rv_binddatas.xml",
                "tt_mime_type.pro", "tt_na.czl", "tt_nd", "omsdk_v_1_0.js",
                "libEncryptorP.so", "libPglmetasec_ov.so", "libapminsighta.so", "libapminsightb.so",
            }:
                issues.append(f"Obsolete advertising payload: {name}")
        for abi, (offset, expected) in NATIVE_REWARD.items():
            lib = apk.read(f"lib/{abi}/libil2cpp.so")
            expected = bytes.fromhex(expected)
            if (lib[offset:offset + len(expected)] != expected
                    or b"UnityEngine.PlayerPrefs::Save\0" not in lib[offset:offset + 150]):
                issues.append(f"{abi}: direct reward entry is missing")
    if issues:
        raise SystemExit("\n".join(issues))
    print("Verified the advertising class/payload exclusions and both ABI reward entries.")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("apk")
    verify(parser.parse_args().apk)
