#!/usr/bin/env python3
"""Rebuild .amxd from updated .maxpat using existing .amxd as template."""

import struct
import json

AMXD = "Butterfly Chaos.amxd"
MAXPAT = "Butterfly Chaos.maxpat"

def main():
    # Read existing .amxd to get header and footer
    with open(AMXD, "rb") as f:
        data = f.read()

    orig_json_len = struct.unpack_from("<I", data, 28)[0]
    header = bytearray(data[:32])
    footer = data[32 + orig_json_len:]

    print(f"Original: header=32 bytes, json={orig_json_len} bytes, footer={len(footer)} bytes")

    # Read updated .maxpat
    with open(MAXPAT, "r") as f:
        patch = json.load(f)

    # Re-encode JSON (match the indent style used in .amxd)
    json_bytes = json.dumps(patch, indent="\t").encode("utf-8")

    # Update JSON length in header
    struct.pack_into("<I", header, 28, len(json_bytes))

    # Write new .amxd
    with open(AMXD, "wb") as f:
        f.write(bytes(header))
        f.write(json_bytes)
        f.write(footer)

    print(f"Rebuilt:  header=32 bytes, json={len(json_bytes)} bytes, footer={len(footer)} bytes")
    print(f"Written to {AMXD}")

if __name__ == "__main__":
    main()
