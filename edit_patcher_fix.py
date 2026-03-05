#!/usr/bin/env python3
"""Fix Hz toggle and numbox sizing/visibility."""

import json

MAXPAT = "Butterfly Chaos.maxpat"

def main():
    with open(MAXPAT, "r") as f:
        patch = json.load(f)

    boxes = patch["patcher"]["boxes"]

    for item in boxes:
        box = item["box"]
        bid = box.get("id", "")

        if bid == "obj-hz-toggle":
            # Make taller, wider, and use distinct on/off text
            box["presentation_rect"] = [406.0, 68.0, 42.0, 16.0]
            box["patching_rect"] = [520.0, 140.0, 42.0, 16.0]
            box["text"] = "Spd"
            box["texton"] = "Hz"
            box["fontsize"] = 9.0
            box["saved_attribute_attributes"]["valueof"]["parameter_enum"] = ["Spd", "Hz"]
            print(f"Fixed {bid}: 42x16, text Spd/Hz")

        elif bid == "obj-hz-numbox":
            # Make taller, reposition next to wider toggle
            box["presentation_rect"] = [450.0, 68.0, 46.0, 16.0]
            box["patching_rect"] = [570.0, 140.0, 46.0, 16.0]
            print(f"Fixed {bid}: 46x16, repositioned")

    with open(MAXPAT, "w") as f:
        json.dump(patch, f, indent="\t")

    print("Saved.")

if __name__ == "__main__":
    main()
