"""Redirect the two Unity reward bridges to their original local delegates."""
import argparse
import hashlib
from pathlib import Path
import struct

PATCHES = {
    "arm64-v8a": {
        "sha256": "4ddaea2bc3dbd032d8e422ae5cb938ce5a40de2d24fec22814439b211384af55",
        "android_reward": 0x1002148,
        "android_invoke": 0x1019AA4,
        "native_reward": 0x1018188,
        "native_invoke": 0x1018380,
        "clock": 0xB5AC5C,
        "resolve_icall": 0x5EBD64,
        "timestamp": 0x18F1A10,
        "bss_size": 23700616 + 24 * 64 + 32,
        "segment_size": 64 + 56 + 40,
        "disable": (0x1001F38, 0x1002020, 0x1002EA8, 0x1017DC8, 0x1017EBC, 0x1017FA4, 0x10182A0),
    },
    "armeabi-v7a": {
        "sha256": "7dc9f190338416ea07c60aec33e9f5643cafa4c9493112f484f81e27af1f0f9b",
        "android_reward": 0xE9042C,
        "android_invoke": 0xEAE7D8,
        "native_reward": 0xEACA54,
        "native_invoke": 0xEACCBC,
        "clock": 0x9139A4,
        "resolve_icall": 0x2D4AFC,
        "timestamp": 0x12EDC78,
        "bss_size": 19234036 + 23 * 40 + 20,
        "segment_size": 52 + 2 * 32 + 20,
        "disable": (0xE901BC, 0xE902CC, 0xE91430, 0xEAC5D8, 0xEAC6F4, 0xEAC804, 0xEACB94),
    },
}


def branch(address, destination, arm64, link=False):
    distance = destination - address - (0 if arm64 else 8)
    mask = 0x3FFFFFF if arm64 else 0xFFFFFF
    op = (0x94000000 if link else 0x14000000) if arm64 else (0xEB000000 if link else 0xEA000000)
    return op | ((distance // 4) & mask)


def direct_reward(data, spec, arm64):
    """Install a Unity-main-thread debounce, invoke the reward, then flush PlayerPrefs."""
    start = spec["android_reward"]
    stamp = spec["timestamp"]
    for field in ("segment_size", "bss_size"):
        field_type = "<Q" if arm64 else "<I"
        size = struct.unpack_from(field_type, data, spec[field])[0]
        struct.pack_into(field_type, data, spec[field], size + 4)

    if arm64:
        page_delta = ((stamp >> 12) - ((start + 0x14) >> 12)) & 0x1FFFFF
        timestamp_page = 0x90000008 | ((page_delta & 3) << 29) | ((page_delta >> 2) << 5)
        timestamp_address = 0x91000108 | ((stamp & 0xFFF) << 10)
        words = (
            0xB40002E1, 0xA9BF7BF3, 0xAA0103F3, 0xAA1F03E0,  # Null check; save x19/lr and delegate.
            branch(start + 0x10, spec["clock"], True, True), timestamp_page, timestamp_address,
            0xBD400101, 0x1E202028, 0x540000A0,  # Load previous timestamp; accept if zero.
            0x1E213802, 0x1E2B1003, 0x1E232040, 0x5400012B,  # Return if elapsed < 0.375 s.
            0xBD000100, 0xAA1303E0, 0xAA1F03E1,  # Record timestamp; set (delegate, null).
            branch(start + 0x44, spec["android_invoke"], True, True),
            0x100000C0, branch(start + 0x4C, spec["resolve_icall"], True, True),
            0xB4000040, 0xD63F0000, 0xA8C17BF3, 0xD65F03C0,  # Save if resolved; restore and return.
        )
    else:
        words = (
            0xE3510000, 0x012FFF1E, 0xE92D4010, 0xE1A04001, 0xE3A00000,  # Null check; save r4/lr and delegate.
            branch(start + 0x14, spec["clock"], False, True),
            0xEE000A10, 0xE59F2048, 0xE08F2002, 0xEDD20A00,
            0xEEF50A40, 0xEEF1FA10, 0x0A000004,  # Accept if previous timestamp is zero.
            0xEE301A60, 0xEEF51A08, 0xEEB41A61, 0xEEF1FA10, 0xBA000007,  # Return if elapsed < 0.375 s.
            0xED820A00, 0xE1A00004, 0xE3A01000,  # Record timestamp; set (delegate, null).
            branch(start + 0x54, spec["android_invoke"], False, True),
            0xE28F0010, branch(start + 0x5C, spec["resolve_icall"], False, True),
            0xE3500000, 0x112FFF30, 0xE8BD8010,  # Save if resolved; restore and return.
            stamp - start - 0x28,  # Literal used by add r2, pc, r2 at +0x20.
        )
    code = struct.pack(f"<{len(words)}I", *words) + b"UnityEngine.PlayerPrefs::Save\0"
    data[start:start + len(code)] = code


def patch(root):
    prepared = []
    for abi, spec in PATCHES.items():
        path = root / "lib" / abi / "libil2cpp.so"
        original = path.read_bytes()
        if hashlib.sha256(original).hexdigest() != spec["sha256"]:
            raise ValueError(f"Unexpected {abi} libil2cpp.so SHA-256")
        data = bytearray(original)
        arm64 = abi == "arm64-v8a"
        ret = 0xD65F03C0 if arm64 else 0xE12FFF1E
        for offset in spec["disable"]:
            struct.pack_into("<I", data, offset, ret)

        direct_reward(data, spec, arm64)

        # The legacy Nativebridge stores its delegate in an instance field.
        # Clear the field before invoking it so a repeated call cannot pay twice.
        start = spec["native_reward"]
        if arm64:
            # ldr x8, [x0,#0x28]; str xzr, [x0,#0x28]; mov x0,x8; ...
            struct.pack_into("<7I", data, start, 0xF9401408, 0xF900141F, 0xAA0803E0,
                             0xB4000060, 0xAA1F03E1,
                             branch(start + 20, spec["native_invoke"], arm64), ret)
        else:
            # ldr r2,[r0,#0x14]; mov r1,#0; str r1,[r0,#0x14]; ...
            struct.pack_into("<7I", data, start, 0xE5902014, 0xE3A01000, 0xE5801014,
                             0xE3520000, 0x012FFF1E, 0xE1A00002,
                             branch(start + 24, spec["native_invoke"], arm64))
        prepared.append((path, data))
    for path, data in prepared:
        path.write_bytes(data)
        print(f"Patched {path.parent.name} IL2CPP")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("project", type=Path)
    patch(parser.parse_args().project)
