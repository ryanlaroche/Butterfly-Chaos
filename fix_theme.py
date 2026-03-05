#!/usr/bin/env python3
"""Let the theme handle it. Remove forced colors so device adapts to any theme.

- Panels: remove bgcolor → follows theme (light on light, dark on dark)
- Text: live.comment without textcolor → follows theme automatically
- X/Y/Z labels: keep colored (mid-brightness, readable on any bg)
- JSUI: revert to original size (viz area only)
"""

import json, struct, shutil

AMXD = "Butterfly Chaos.amxd"
ULIB = "/Users/ryanlaroche/Music/Ableton/User Library/Presets/MIDI Effects/Max MIDI Effect/Butterfly Chaos.amxd"

with open(AMXD, "rb") as f:
    data = f.read()

json_len = struct.unpack_from("<I", data, 28)[0]
header = bytearray(data[:32])
patch = json.loads(data[32:32 + json_len])

# Text that should follow theme (no forced color)
THEME_TEXT = {
    "obj-title", "obj-map-hdr", "obj-param-hdr",
    "obj-dest-x", "obj-dest-y", "obj-dest-z",
}

# Colored axis labels (keep these)
COLORED_TEXT = {
    "obj-x-label": [0.95, 0.3, 0.3, 1.0],
    "obj-y-label": [0.3, 0.95, 0.4, 1.0],
    "obj-z-label": [0.3, 0.5, 0.95, 1.0],
}

for item in patch["patcher"]["boxes"]:
    box = item["box"]
    bid = box.get("id", "")

    # Theme-following text: live.comment, remove textcolor
    if bid in THEME_TEXT:
        box["maxclass"] = "live.comment"
        box.pop("textcolor", None)
        box.pop("bgfillcolor", None)
        print(f"  {bid}: live.comment (theme-adaptive)")

    # Colored axis labels: live.comment, keep color
    if bid in COLORED_TEXT:
        box["maxclass"] = "live.comment"
        box["textcolor"] = COLORED_TEXT[bid]
        print(f"  {bid}: live.comment colored={COLORED_TEXT[bid]}")

    # Panels: remove forced bgcolor, let theme decide
    if bid == "obj-panel-bg":
        box["maxclass"] = "panel"
        box["presentation"] = 1  # make sure visible
        box.pop("bgcolor", None)
        box.pop("bgfillcolor", None)
        box.pop("style", None)
        box["mode"] = 0
        box["rounded"] = 0
        print(f"  {bid}: panel (theme-adaptive, no bgcolor)")

    if bid == "obj-panel-map":
        box["maxclass"] = "panel"
        box["presentation"] = 1
        box.pop("bgcolor", None)
        box.pop("bgfillcolor", None)
        box.pop("style", None)
        box["mode"] = 0
        box["rounded"] = 4
        print(f"  {bid}: panel (theme-adaptive, no bgcolor)")

    # JSUI: revert to original size, remove background/ignoreclick
    if bid == "obj-jsui":
        box["presentation_rect"] = [56.0, 20.0, 200.0, 146.0]
        box.pop("background", None)
        box.pop("ignoreclick", None)
        print(f"  {bid}: reverted to original size")

# Remove patcher-level style override
patch["patcher"].pop("style", None)

# Save
json_bytes = json.dumps(patch, indent="\t").encode("utf-8")
struct.pack_into("<I", header, 28, len(json_bytes))
with open(AMXD, "wb") as f:
    f.write(bytes(header))
    f.write(json_bytes)
with open("Butterfly Chaos.maxpat", "w") as f:
    json.dump(patch, f, indent="\t")
shutil.copy2(AMXD, ULIB)
print("\nDone.")
