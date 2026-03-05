#!/usr/bin/env python3
"""Add Hz mode toggle and numbox to Butterfly Chaos patcher."""

import json

MAXPAT = "Butterfly Chaos.maxpat"
SHIFT_Y = 16.0

# IDs of mapping-section elements to shift down
SHIFT_IDS = {
    "obj-map-hdr", "obj-x-label", "obj-amount-x", "obj-mapbtn-x", "obj-dest-x",
    "obj-y-label", "obj-amount-y", "obj-mapbtn-y", "obj-dest-y",
    "obj-z-label", "obj-amount-z", "obj-mapbtn-z", "obj-dest-z",
    "obj-param-hdr",
}

# IDs whose presentation height should extend by SHIFT_Y
EXTEND_IDS = {"obj-ms-x", "obj-ms-y", "obj-ms-z", "obj-jsui"}

def main():
    with open(MAXPAT, "r") as f:
        patch = json.load(f)

    patcher = patch["patcher"]
    boxes = patcher["boxes"]
    lines = patcher["lines"]

    # --- Shift mapping elements down ---
    for item in boxes:
        box = item["box"]
        bid = box.get("id", "")

        if bid in SHIFT_IDS and "presentation_rect" in box:
            box["presentation_rect"][1] += SHIFT_Y

        if bid in EXTEND_IDS and "presentation_rect" in box:
            box["presentation_rect"][3] += SHIFT_Y

        # Shift mapping background panel
        if bid == "obj-panel-map" and "presentation_rect" in box:
            box["presentation_rect"][1] += SHIFT_Y

        # Extend main background panel height
        if bid == "obj-panel-bg" and "presentation_rect" in box:
            box["presentation_rect"][3] += SHIFT_Y

    # --- Update openrect height ---
    patcher["openrect"][3] += SHIFT_Y

    # --- Add new objects ---

    # Hz toggle button
    hz_toggle = {
        "box": {
            "id": "obj-hz-toggle",
            "maxclass": "live.text",
            "numinlets": 1,
            "numoutlets": 2,
            "outlettype": ["", ""],
            "patching_rect": [520.0, 140.0, 36.0, 14.0],
            "presentation": 1,
            "presentation_rect": [406.0, 68.0, 36.0, 14.0],
            "parameter_enable": 1,
            "mode": 1,
            "saved_attribute_attributes": {
                "valueof": {
                    "parameter_longname": "Hz Mode",
                    "parameter_shortname": "Hz",
                    "parameter_type": 2,
                    "parameter_mmax": 1.0,
                    "parameter_modmode": 0,
                    "parameter_enum": ["Hz", "Hz"],
                    "parameter_info": "Toggle audio-rate Hz mode for speed control",
                    "parameter_initial_enable": 1,
                    "parameter_initial": [0]
                }
            },
            "varname": "hz_mode",
            "text": "Hz",
            "texton": "Hz",
            "fontsize": 9.0,
            "annotation": "Toggle audio-rate Hz mode",
            "annotation_name": "Hz Mode"
        }
    }

    # Hz frequency numbox
    hz_numbox = {
        "box": {
            "id": "obj-hz-numbox",
            "maxclass": "live.numbox",
            "numinlets": 1,
            "numoutlets": 2,
            "outlettype": ["", "float"],
            "patching_rect": [570.0, 140.0, 50.0, 14.0],
            "presentation": 1,
            "presentation_rect": [444.0, 68.0, 50.0, 14.0],
            "parameter_enable": 1,
            "saved_attribute_attributes": {
                "valueof": {
                    "parameter_longname": "Frequency",
                    "parameter_shortname": "Freq",
                    "parameter_type": 0,
                    "parameter_unitstyle": 3,
                    "parameter_mmin": 0.01,
                    "parameter_mmax": 10000.0,
                    "parameter_initial": [1.0],
                    "parameter_initial_enable": 1,
                    "parameter_modmode": 0,
                    "parameter_info": "Frequency in Hz for audio-rate mode"
                }
            },
            "varname": "frequency",
            "annotation": "Frequency in Hz for audio-rate speed",
            "annotation_name": "Frequency"
        }
    }

    # Prepend objects (non-presentation)
    msg_hzmode = {
        "box": {
            "id": "obj-msg-hzmode",
            "maxclass": "newobj",
            "numinlets": 1,
            "numoutlets": 1,
            "outlettype": [""],
            "patching_rect": [520.0, 165.0, 110.0, 20.0],
            "text": "prepend set_hz_mode"
        }
    }

    msg_freq = {
        "box": {
            "id": "obj-msg-freq",
            "maxclass": "newobj",
            "numinlets": 1,
            "numoutlets": 1,
            "outlettype": [""],
            "patching_rect": [570.0, 165.0, 110.0, 20.0],
            "text": "prepend set_frequency"
        }
    }

    boxes.extend([hz_toggle, hz_numbox, msg_hzmode, msg_freq])

    # --- Add patchlines ---

    # Find obj-js ID for destination
    js_id = "obj-js"

    new_lines = [
        # Hz toggle → prepend set_hz_mode
        {"patchline": {"source": ["obj-hz-toggle", 0], "destination": ["obj-msg-hzmode", 0]}},
        # prepend set_hz_mode → js
        {"patchline": {"source": ["obj-msg-hzmode", 0], "destination": [js_id, 0]}},
        # Hz numbox → prepend set_frequency
        {"patchline": {"source": ["obj-hz-numbox", 0], "destination": ["obj-msg-freq", 0]}},
        # prepend set_frequency → js
        {"patchline": {"source": ["obj-msg-freq", 0], "destination": [js_id, 0]}},
    ]

    lines.extend(new_lines)

    # --- Add to parameters dict if it exists ---
    if "parameters" in patcher:
        params = patcher["parameters"]
        params["obj-hz-toggle"] = ["Hz Mode", "Hz", 0]
        params["obj-hz-numbox"] = ["Frequency", "Freq", 0]

    # --- Save ---
    with open(MAXPAT, "w") as f:
        json.dump(patch, f, indent="\t")

    print(f"Done. Updated {MAXPAT}")
    print(f"  - Shifted {len(SHIFT_IDS)} mapping elements down {SHIFT_Y}px")
    print(f"  - Extended {len(EXTEND_IDS)} elements + bg panel + openrect")
    print(f"  - Added 4 new objects + 4 patchlines")

if __name__ == "__main__":
    main()
