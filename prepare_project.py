"""Prepare an Apktool project decoded from Doge and Bee 1.0.6."""
import argparse
from pathlib import Path
import re
import shutil
from xml.etree import ElementTree as ET

from patch_il2cpp import patch as patch_il2cpp
from verify_apk import AD_CLASSES, is_ad_class

ANDROID_URI = "http://schemas.android.com/apk/res/android"
ANDROID_NAME = f"{{{ANDROID_URI}}}name"
AD_PAYLOADS = {
    "audience_network.dex", "dynamic_default.json", "rv_binddatas.xml", "tt_mime_type.pro",
    "tt_na.czl", "tt_nd", "omsdk_v_1_0.js", "libEncryptorP.so", "libPglmetasec_ov.so",
    "libapminsighta.so", "libapminsightb.so", "stamp-cert-sha256",
    "play-services-ads-base.properties", "play-services-ads-lite.properties",
    "play-services-ads.properties", "user-messaging-platform.properties",
}
AD_RESOURCES = re.compile(
    r"^(?:\$?applovin|com\.applovin|tt_|mbridge|exo|admob|omsdk|mediation_|max_|"
    r"campaign\.|dy(?:action|effect|strategy)|msplashdata|native_ad_|offline_.*(?:ad|notification))",
    re.I,
)


def stub(source, signature, result="return-void"):
    pattern = rf"^(\.method [^\n]* {re.escape(signature)})\n.*?^\.end method"
    body = f"    .locals 0\n    {result}"
    if result == "null":
        body = "    .locals 1\n    const/4 v0, 0x0\n    return-object v0"
    if result == "empty":
        body = '    .locals 1\n    const-string v0, ""\n    return-object v0'
    if result in {"true", "false"}:
        value = {"true": "0x1", "false": "0x0"}[result]
        body = f"    .locals 1\n    const/4 v0, {value}\n    return v0"
    source, count = re.subn(pattern, lambda m: f"{m[1]}\n{body}\n.end method", source, flags=re.M | re.S)
    if count != 1:
        raise ValueError(f"Expected one Smali method {signature}, found {count}")
    return source


def patch_android_bridge(root):
    player = root / "smali_classes3/com/unity3d/player"
    activity = player / "UnityPlayerActivity.smali"
    source = activity.read_text(encoding="utf-8")
    source = re.sub(r"^    invoke-static \{p0\}, Lcom/unity3d/player/"
                    r"(?:AppLovinMaxSDK;->init|NetworkUtil;->checkNetworkState)\(Landroid/app/Activity;\)V\n",
                    "\n", source, flags=re.M)
    for name in ("interADTimer()V", "showBannerAd_PYH(Z)V",
                 "showInterstitialAd_PYH()V", "showRewardedVideoAd_PYH()V"):
        source = stub(source, name)
    activity.write_text(source, encoding="utf-8")

    unity = player / "UnityPlayer.smali"
    source = unity.read_text(encoding="utf-8")
    for name, result in {
        "registerLaunch()V": "return-void",
        "generateSplashView(Landroid/content/Context;)Lcom/unity3d/player/p;": "null",
        "isLaunchScreenAdsFinished()Z": "true",
        "isShouldShowLaunchScreenAds()Z": "false",
        "shouldRegisterLaunch(Landroid/content/Context;)Z": "false",
    }.items():
        source = stub(source, name, result)
    source, count = re.subn(
        r"    invoke-static \{\}, Lcom/unity3d/splash/services/core/device/Device;->getUniqueEventId\(\)Ljava/lang/String;\n\n"
        r"    move-result-object v1",
        "    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;\n\n"
        "    move-result-object v1\n\n"
        "    invoke-virtual {v1}, Ljava/util/UUID;->toString()Ljava/lang/String;\n\n"
        "    move-result-object v1",
        source,
    )
    # A regenerated project keeps the original persisted ID storage layout.
    if count != 1 and "Ljava/util/UUID;->randomUUID()" not in source:
        source = stub(source, "getDeviceId()Ljava/lang/String;", "empty")
    unity.write_text(source, encoding="utf-8")


def patch_manifest(root):
    path = root / "AndroidManifest.xml"
    ET.register_namespace("android", ANDROID_URI)
    tree = ET.parse(path)
    manifest = tree.getroot()
    for container in (manifest, manifest.find("application"), manifest.find("queries")):
        if container is None:
            continue
        for child in list(container):
            for node in child.iter() if container.tag == "queries" else (child,):
                name = node.get(ANDROID_NAME, "")
                if (name.replace(".", "/").startswith(AD_CLASSES)
                        or name in {"com.google.android.gms.permission.AD_ID", "com.facebook.katana"}
                        or name.startswith(("applovin.", "com.android.stamp.", "com.android.vending."))):
                    container.remove(child)
                    break
    ET.indent(tree, space="    ")
    tree.write(path, encoding="utf-8", xml_declaration=True)


def strip_sdk(root):
    asset_smali = root / "smali_assets"
    if asset_smali.is_dir():
        shutil.rmtree(asset_smali)
    classes_removed = 0
    for dex in root.glob("smali*"):
        for file in dex.rglob("*.smali"):
            name = file.relative_to(dex).as_posix()
            if (is_ad_class(name)
                    or name.startswith(("com/sw/bhgg/R$", "com/unity3d/player/R$",
                                        "com/unity3d/player/UnityPlayerActivity$2."))
                    or re.fullmatch(r"com/unity3d/player/UnityPlayerActivity\$[134](?:\$1)?\.smali", name)
                    or name in {"com/sw/bhgg/R.smali", "com/unity3d/player/R.smali",
                                "com/unity3d/player/IAdsCompletedCallback.smali",
                                "com/unity3d/player/UnityPlayer$d.smali",
                                "com/unity3d/player/UnityPlayer$e.smali"}):
                file.unlink()
                classes_removed += 1
    for folder in ("assets", "lib", "unknown", "res", "original"):
        for file in (root / folder).rglob("*"):
            if file.is_file() and file.name in AD_PAYLOADS:
                file.unlink()
    metadata = root / "apktool.yml"
    lines = metadata.read_text(encoding="utf-8").splitlines(keepends=True)
    metadata.write_text("".join(line for line in lines
                                if line.split(":")[0].strip() not in AD_PAYLOADS), encoding="utf-8")
    print(f"Removed {classes_removed} SDK classes and generated resource classes")


def strip_resources(root):
    public = root / "res/values/public.xml"
    public_tree = ET.parse(public)
    file_defs = {}
    value_defs = {}
    for folder in (root / "res").iterdir():
        resource_type = folder.name.split("-")[0]
        if resource_type == "values":
            for file in folder.glob("*.xml"):
                if file == public:
                    continue
                tree = ET.parse(file)
                for entry in tree.getroot():
                    key = (entry.get("type", entry.tag), entry.get("name", ""))
                    if key[0] in {"string-array", "integer-array"}:
                        key = ("array", key[1])
                    value_defs.setdefault(key, []).append((file, tree, entry))
        else:
            for file in folder.iterdir():
                key = (resource_type, file.name.split(".")[0])
                file_defs.setdefault(key, []).append(file)

    entries = {(node.attrib["type"], node.attrib["name"]): node for node in public_tree.getroot()}
    suspects = {key for key in entries if AD_RESOURCES.search(key[1])}
    by_id = {node.attrib["id"].lower(): key for key, node in entries.items() if key in suspects}
    for dex in root.glob("smali*"):
        for file in dex.rglob("*.smali"):
            for value in re.findall(r"\b0x7f[0-9a-f]{6}\b", file.read_text(encoding="utf-8")):
                suspects.discard(by_id.get(value))

    reference = re.compile(r"[@?]\+?([a-zA-Z_-]+)/([\w.$]+)")
    pending = [(root / "AndroidManifest.xml").read_text(encoding="utf-8")]
    for key in entries.keys() - suspects:
        pending.extend(ET.tostring(node, encoding="unicode") for _, _, node in value_defs.get(key, []))
        pending.extend(file.read_text(encoding="utf-8") for file in file_defs.get(key, []) if file.suffix == ".xml")
    while pending:
        for key in reference.findall(pending.pop()):
            if key in suspects:
                suspects.remove(key)
                pending.extend(ET.tostring(node, encoding="unicode") for _, _, node in value_defs.get(key, []))
                pending.extend(file.read_text(encoding="utf-8") for file in file_defs.get(key, []) if file.suffix == ".xml")
    suspects.add(("raw", "omsdk_v_1_0"))
    changed = {}
    for key in sorted(suspects):
        for file in file_defs.get(key, []):
            file.unlink()
        for file, tree, entry in value_defs.get(key, []):
            tree.getroot().remove(entry)
            changed[file] = tree
        if key in entries:
            public_tree.getroot().remove(entries[key])
    if suspects:
        changed[public] = public_tree
    for file, tree in changed.items():
        ET.indent(tree, space="    ")
        tree.write(file, encoding="utf-8", xml_declaration=True)
    print(f"Removed {len(suspects)} advertising resource names")


def prepare(root):
    patch_il2cpp(root)
    patch_android_bridge(root)
    patch_manifest(root)
    strip_sdk(root)
    strip_resources(root)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("project", type=Path)
    prepare(parser.parse_args().project)
