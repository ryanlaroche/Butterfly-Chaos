#!/usr/bin/env python3
"""Repurpose existing objects for Hz mode — no new objects needed."""

import json, struct, shutil

AMXD = "Butterfly Chaos.amxd"
ULIB = "/Users/ryanlaroche/Music/Ableton/User Library/Presets/MIDI Effects/Max MIDI Effect/Butterfly Chaos.amxd"

with open(AMXD, "rb") as f:
    data = f.read()

json_len = struct.unpack_from("<I", data, 28)[0]
header = bytearray(data[:32])
patch = json.loads(data[32:32 + json_len])

for item in patch["patcher"]["boxes"]:
    box = item["box"]
    bid = box.get("id", "")

    # === 1. Perturb button → Hz toggle ===
    if bid == "obj-perturb-btn":
        box["mode"] = 1  # toggle instead of momentary
        box["text"] = "Spd"
        box["texton"] = "Hz"
        vo = box["saved_attribute_attributes"]["valueof"]
        vo["parameter_longname"] = "Hz Mode"
        vo["parameter_shortname"] = "Hz"
        vo["parameter_enum"] = ["Spd", "Hz"]
        vo["parameter_info"] = "Toggle between Speed (0-5) and Hz frequency mode"
        box["annotation"] = "Toggle Hz frequency mode"
        box["hint"] = "Toggle Hz frequency mode"
        box["annotation_name"] = "Hz Mode"
        box["varname"] = "hz_mode"
        print(f"  {bid}: Perturb → Hz toggle (mode 1)")

    # === 2. Message box: "perturb" → "set_hz_mode $1" ===
    if bid == "obj-msg-perturb":
        box["text"] = "set_hz_mode $1"
        print(f"  {bid}: 'perturb' → 'set_hz_mode $1'")

    # === 3. Speed dial: extend range for Hz input ===
    if bid == "obj-speed":
        vo = box["saved_attribute_attributes"]["valueof"]
        vo["parameter_mmax"] = 10000.0
        vo["parameter_info"] = "Speed (0-5 normal) or Hz frequency when Hz mode is on"
        box["annotation"] = "Speed / Hz frequency"
        box["hint"] = "Speed / Hz frequency"
        print(f"  {bid}: max 5.0 → 10000.0")

# === 4. Update parameters dict ===
params = patch["patcher"].get("parameters", {})
if "obj-perturb-btn" in params:
    params["obj-perturb-btn"] = ["Hz Mode", "Hz", 0]
    print("  parameters dict updated")

# Save
json_bytes = json.dumps(patch, indent="\t").encode("utf-8")
struct.pack_into("<I", header, 28, len(json_bytes))
with open(AMXD, "wb") as f:
    f.write(bytes(header))
    f.write(json_bytes)
with open("Butterfly Chaos.maxpat", "w") as f:
    json.dump(patch, f, indent="\t")
shutil.copy2(AMXD, ULIB)
print("\nDone. Rebuilt .amxd and copied to User Library.")
