# Max for Live Plugin Development with Claude Code

## Overview

This document trains Claude Code to develop Max for Live (M4L) plugins, with a focus on MIDI effects and modulation mapping. The primary output format is `.amxd` files ready to load in Ableton Live.

## Architecture & Toolchain

The development approach uses **Python (py2max)** to programmatically generate Max patcher JSON, then wraps it with the `.amxd` binary envelope. This allows fully offline generation of working M4L devices without needing Max or Live running.

### Required Setup

```bash
pip install py2max
```

### The Two-Step Build Process

1. **Generate the patcher JSON** using py2max (produces `.maxpat`-compatible JSON)
2. **Wrap as `.amxd`** by adding the binary header/footer that tells Live the device type

---

## The .amxd File Format

An `.amxd` file is a `.maxpat` JSON file sandwiched between binary header and footer bytes.

### Binary Header (32 bytes)

The header encodes the **device type** and the **length of the JSON payload**.

| Offset | Length | Content | Notes |
|--------|--------|---------|-------|
| 0–3 | 4 bytes | Device type magic | See table below |
| 4–27 | 24 bytes | Fixed metadata | Consistent across devices of same type |
| 28–31 | 4 bytes | JSON length | 32-bit little-endian integer |

**Device type magic bytes:**

| Device Type | ASCII Prefix | Hex |
|-------------|-------------|-----|
| Audio Effect | `ampf` | `61 6D 70 66` |
| MIDI Effect | `mmpf` | `6D 6D 70 66` |
| Instrument | `impf` | `69 6D 70 66` |

### Binary Footer

A short binary block (~20–40 bytes) containing a checksum. For programmatic generation, extract footers from known-good template `.amxd` files of each type.

### Practical Approach: Template Wrapping

The most reliable method is to use **template `.amxd` files** — one for each device type (MIDI effect, audio effect, instrument). These templates are minimal empty devices created in Max/Live. The workflow:

1. Read template `.amxd`, locate the JSON content between header and footer
2. Replace the JSON with your generated patcher JSON
3. Update the JSON length field (bytes 28–31, little-endian)
4. Write the new `.amxd`

```python
import struct
import json

def read_amxd(filepath):
    """Read an .amxd file, returning (header, json_dict, footer)."""
    with open(filepath, 'rb') as f:
        data = f.read()
    # JSON length is at bytes 28-31, little-endian
    json_length = struct.unpack_from('<I', data, 28)[0]
    header = data[:32]
    json_bytes = data[32:32 + json_length]
    footer = data[32 + json_length:]
    patch_dict = json.loads(json_bytes.decode('utf-8'))
    return header, patch_dict, footer

def write_amxd(filepath, header, patch_dict, footer):
    """Write an .amxd file from components."""
    json_bytes = json.dumps(patch_dict, indent=1).encode('utf-8')
    # Update JSON length in header
    new_header = bytearray(header)
    struct.pack_into('<I', new_header, 28, len(json_bytes))
    with open(filepath, 'wb') as f:
        f.write(bytes(new_header))
        f.write(json_bytes)
        f.write(footer)
```

### Alternative: Direct Generation

If no template is available, construct the header manually:

```python
def make_amxd_header(device_type, json_length):
    """Create a minimal .amxd header.
    device_type: 'midi_effect', 'audio_effect', or 'instrument'
    """
    magic = {
        'midi_effect':  b'\x6d\x6d\x70\x66',   # mmpf
        'audio_effect': b'\x61\x6d\x70\x66',    # ampf
        'instrument':   b'\x69\x6d\x70\x66',    # impf
    }
    header = bytearray(32)
    header[0:4] = magic[device_type]
    # Bytes 4-27: standard metadata (version info, flags)
    # These values are from a Live 12 template:
    header[4:8] = b'\x00\x00\x00\x01'   # version
    header[8:12] = b'\x00\x00\x00\x00'  # flags
    header[12:16] = b'\x00\x00\x00\x00'
    header[16:20] = b'\x00\x00\x00\x00'
    header[20:24] = b'\x00\x00\x00\x00'
    header[24:28] = b'\x00\x00\x00\x00'
    struct.pack_into('<I', header, 28, json_length)
    return bytes(header)
```

> **IMPORTANT**: For production use, ALWAYS prefer the template-wrapping approach. The direct generation method may produce files that some versions of Live reject due to missing checksum/footer data. Create templates by saving empty devices from within Live/Max.

---

## The .maxpat JSON Structure

The `.maxpat` format (and the JSON inside `.amxd`) uses a hierarchical structure:

```json
{
  "patcher": {
    "fileversion": 1,
    "appversion": { "major": 8, "minor": 6, "revision": 5, "architecture": "x64", "modernui": 1 },
    "classnamespace": "box",
    "rect": [100, 100, 600, 400],
    "openinpresentation": 1,
    "default_fontsize": 12.0,
    "default_fontname": "Arial",
    "gridonopen": 1,
    "gridsize": [15.0, 15.0],
    "gridsnaponopen": 1,
    "toolbarvisible": 1,
    "boxanimatetime": 200,
    "enablehscroll": 1,
    "enablevscroll": 1,
    "devicewidth": 400,
    "description": "",
    "tags": "",
    "style": "",
    "boxes": [ ... ],
    "lines": [ ... ],
    "parameters": { ... },
    "dependency_cache": [],
    "autosave": 0
  }
}
```

### Box Structure

Every object in Max is a "box":

```json
{
  "box": {
    "id": "obj-1",
    "maxclass": "newobj",
    "text": "midiin",
    "numinlets": 1,
    "numoutlets": 1,
    "outlettype": ["int"],
    "patching_rect": [100.0, 100.0, 50.0, 22.0]
  }
}
```

### Patchline Structure

Connections between boxes:

```json
{
  "patchline": {
    "source": ["obj-1", 0],
    "destination": ["obj-2", 0]
  }
}
```

### Key Properties for M4L Devices

- `"openinpresentation": 1` — Device opens in presentation mode (required for M4L)
- `"devicewidth": N` — Width of the device panel in pixels (standard: 250–600)
- `"amxdtype": 1633771873` — Device type identifier (embedded in JSON too)

---

## py2max Usage for M4L Devices

### Basic MIDI Effect Template

```python
from py2max import Patcher

p = Patcher('my_midi_effect.maxpat')

# REQUIRED: MIDI thru chain (all M4L MIDI effects must pass MIDI through)
midiin = p.add('midiin')
midiout = p.add('midiout')
p.link(midiin, midiout)

# Add your processing
# ...

p.save()
```

### Setting M4L-Specific Properties

```python
p = Patcher('device.maxpat',
    openinpresentation=1,
    devicewidth=400,
    default_fontname="Arial",
    default_fontsize=12.0
)
```

### Adding Live UI Objects

py2max's `add_textbox` handles most objects. For M4L `live.*` objects, use the maxclass directly:

```python
# live.dial with full parameter configuration
dial = p.add_textbox('live.dial',
    maxclass='live.dial',
    numinlets=1,
    numoutlets=2,
    outlettype=['', 'float'],
    parameter_enable=1,
    varname='rate_dial',
    patching_rect=[50, 50, 44, 47],
    presentation=1,
    presentation_rect=[10, 10, 44, 47],
    saved_attribute_attributes={
        "valueof": {
            "parameter_longname": "Rate",
            "parameter_shortname": "Rate",
            "parameter_type": 0,          # 0=Float, 1=Int, 2=Enum
            "parameter_unitstyle": 1,     # 0=Int, 1=Float, 2=Time, 3=Hz, 4=dB, 5=%, 9=Custom
            "parameter_mmin": 0.0,
            "parameter_mmax": 1.0,
            "parameter_initial_enable": 1,
            "parameter_initial": [0.5],
            "parameter_modmode": 3,       # 0=None, 1=Unipolar, 2=Bipolar, 3=Additive, 4=Absolute
            "parameter_info": "Controls the rate",
            "parameter_invisible": 0      # 0=Automated+Stored, 1=StoredOnly, 2=NotStored
        }
    }
)
```

### live.* UI Object Quick Reference

| Object | maxclass | Use Case | Key Attributes |
|--------|----------|----------|---------------|
| `live.dial` | Rotary knob | Continuous parameters | `parameter_type`, `parameter_mmin/mmax` |
| `live.slider` | Horizontal/vertical slider | Ranges, levels | Same as dial |
| `live.numbox` | Number display/input | Precise values | `appearance` (0-4) |
| `live.toggle` | On/off button | Boolean states | `parameter_type: 1` (Int) |
| `live.tab` | Tab selector | Mode switching | `parameter_type: 2` (Enum) |
| `live.menu` | Dropdown menu | Selection lists | `parameter_type: 2`, range is enum list |
| `live.button` | Momentary button | Triggers | No modulation mode needed |
| `live.text` | Text button with states | Labeled toggles | `text`, `texton` attributes |
| `live.gain~` | Audio fader | Volume control | Audio-rate object |
| `live.meter~` | Level meter | Visual feedback | Audio-rate input |

### Parameter Modulation Modes

Every `live.*` UI object should have a modulation mode set for proper automation in Live:

| Mode Value | Name | Behavior |
|-----------|------|----------|
| 0 | None | Not modulatable |
| 1 | Unipolar | Modulates between min and current value |
| 2 | Bipolar | Modulates symmetrically around current value |
| 3 | Additive | Adds/subtracts half the total range from current |
| 4 | Absolute | Direct value control, ignores current value |

**Best practices from Ableton's guidelines:**
- Use **Bipolar** for Float parameters (most common)
- Use **Absolute** for Int/Enum parameters
- Always set `parameter_invisible: 0` ("Automated and Stored") for user-facing parameters

---

## MIDI Effect Development

### MIDI Data Flow

All M4L MIDI effects MUST:
1. Receive MIDI via `midiin`
2. Pass ALL unprocessed MIDI through to `midiout`
3. Only modify the specific MIDI data they're designed to process

```
midiin → [your processing] → midiout
   ↓                            ↑
   └──── (unmodified pass) ─────┘
```

### Core MIDI Objects

| Object | Purpose | Inlets/Outlets |
|--------|---------|---------------|
| `midiin` | Receive all MIDI from Live | 0 in, 1 out (raw bytes) |
| `midiout` | Send MIDI downstream | 1 in, 0 out |
| `midiparse` | Split raw MIDI into typed streams | 1 in, 7 out (note, poly, ctl, pgm, touch, bend, midi) |
| `midiformat` | Combine typed streams back to raw | 7 in, 1 out |
| `midiselect` | Filter specific MIDI types | 1 in, N+1 out (selected + passthru) |
| `notein` | Parse note messages | 0 in, 3 out (pitch, vel, channel) |
| `noteout` | Send note messages | 3 in, 0 out |
| `ctlin` | Parse CC messages | 0 in, 3 out (value, cc#, channel) |
| `ctlout` | Send CC messages | 3 in, 0 out |
| `bendin` | Parse pitch bend | 0 in, 2 out (value, channel) |
| `bendout` | Send pitch bend | 2 in, 0 out |
| `pgmin` | Parse program change | 0 in, 2 out (pgm, channel) |

### MIDI Effect Pattern: Selective Processing

Use `midiselect` to filter the MIDI you want to process, and let everything else pass through:

```python
p = Patcher('selective_midi.maxpat')

midiin = p.add('midiin')
midiout = p.add('midiout')

# midiselect @note 1 filters note messages
# Left outlet: filtered notes, Right outlet: everything else
midisel = p.add('midiselect @note 1')
p.link(midiin, midisel)

# Pass through unselected MIDI
p.link(midisel, midiout, outlet=1, inlet=0)  # right outlet = passthru

# Process notes (example: transpose)
# midiselect note outlet gives: pitch vel channel
# ... your note processing here ...
# Then format and send to midiout
```

### MIDI Effect Pattern: Note Transformation

```python
p = Patcher('note_transformer.maxpat', openinpresentation=1, devicewidth=300)

midiin = p.add('midiin')
midiout = p.add('midiout')

# Parse and format
parse = p.add('midiparse')
fmt = p.add('midiformat')
p.link(midiin, parse)
p.link(fmt, midiout)

# Pass through non-note data (outlets 1-6 of midiparse → inlets 1-6 of midiformat)
for i in range(1, 7):
    p.link(parse, fmt, outlet=i, inlet=i)

# Process notes (outlet 0 of midiparse = pitch vel pairs)
# Example: add an offset
transpose = p.add('+ 0')  # will be controlled by dial
p.link(parse, transpose, outlet=0, inlet=0)
p.link(transpose, fmt, outlet=0, inlet=0)

# UI control
dial = p.add_textbox('live.dial', maxclass='live.dial', ...)
p.link(dial, transpose, outlet=0, inlet=1)  # set the transpose amount

p.save()
```

### MIDI Effect Pattern: Velocity Curve

```python
# Velocity scaling with a curve
midiin = p.add('midiin')
midiout = p.add('midiout')
parse = p.add('midiparse')
fmt = p.add('midiformat')

# Unpack note to get velocity separately
unpack = p.add('unpack i i')    # pitch, vel
pack = p.add('pack i i')

# Scale velocity
scale = p.add('scale 0 127 0 127')  # min/max controlled by UI
p.link(parse, unpack)
p.link(unpack, pack, outlet=0, inlet=0)    # pitch through
p.link(unpack, scale, outlet=1, inlet=0)   # velocity to scale
p.link(scale, pack, outlet=0, inlet=1)     # scaled vel back
p.link(pack, fmt)
```

---

## Modulation Mapping to Other Devices

This is one of the most powerful capabilities of M4L — controlling parameters on ANY device in the Live set from your M4L device.

### The Live API Object Hierarchy

```
live_set
  ├── tracks[N]
  │     ├── mixer_device
  │     │     ├── volume (DeviceParameter)
  │     │     ├── panning (DeviceParameter)
  │     │     └── sends[N] (DeviceParameter)
  │     ├── devices[N]
  │     │     └── parameters[N] (DeviceParameter)
  │     └── clip_slots[N]
  │           └── clip
  ├── return_tracks[N]
  ├── master_track
  └── view
        └── selected_track
```

### Key Live API Objects

| Max Object | Purpose |
|-----------|---------|
| `live.path` | Navigate the LOM hierarchy, get object IDs |
| `live.object` | Get/set properties on a Live object |
| `live.observer` | Watch for property changes in real-time |
| `live.remote~` | Control a parameter at signal rate (takes over parameter) |
| `live.modulate~` | Modulate a parameter relative to its current value |
| `live.thisdevice` | Reference to the M4L device itself |

### Pattern: Modulate Another Device's Parameter

This is the core pattern for building modulation devices (LFOs, envelope followers, sequencers, etc.):

```python
p = Patcher('lfo_modulator.maxpat', openinpresentation=1, devicewidth=400)

midiin = p.add('midiin')
midiout = p.add('midiout')
p.link(midiin, midiout)

# === LFO Section ===
# Generate LFO signal (-1 to 1 range for live.modulate~)
cycle = p.add('cycle~ 1')      # LFO oscillator
snapshot = p.add('snapshot~ 20') # Sample signal to control rate
p.link(cycle, snapshot)

# === Mapping Section ===
# Navigate to target parameter
path = p.add('live.path')
modulate = p.add('live.modulate~')  # or live.remote~ for absolute control

# Connect path's ID output to modulate's right inlet
p.link(path, modulate, outlet=0, inlet=1)

# Connect LFO signal to modulate's left inlet
p.link(cycle, modulate, outlet=0, inlet=0)

# === User Mapping Interface ===
# Use live.thisdevice to know our position
thisdevice = p.add('live.thisdevice')

# Button to initiate parameter mapping
map_button = p.add_textbox('live.text',
    maxclass='live.text',
    text='"Map"',
    texton='"Mapping..."',
    # ... parameter attributes ...
)

# When user clicks Map, listen for mouse clicks on parameters
# This uses the "selected_parameter" approach:
sel_path = p.add('live.path')
# Send: path live_set view selected_parameter
# Then grab the ID when user clicks a parameter in Live

p.save()
```

### Pattern: Self-Referencing (Control Own Track)

```python
# Navigate to the track this device is on
thisdevice = p.add('live.thisdevice')
path = p.add('live.path')
obj = p.add('live.object')

# Message to navigate: "path this_device canonical_parent"
# This gets the Track object containing this device
nav_msg = p.add_message('path this_device canonical_parent')

loadbang = p.add('loadbang')
p.link(loadbang, nav_msg)
p.link(nav_msg, path)
p.link(path, obj, outlet=0, inlet=1)  # ID to live.object

# Now you can get/set track properties:
# "get volume" → gets volume DeviceParameter id
# "get devices" → gets list of devices on this track
```

### Pattern: Map to Any Parameter with Persistent Mapping

```python
# This pattern creates a "Map" button that lets users click on any
# parameter in Live to create a persistent mapping.

# live.remote~ with "Use Persistent Mapping" enabled persists across
# save/load. Set this in the Inspector or via JSON attributes.

remote = p.add_textbox('live.remote~',
    maxclass='live.remote~',
    numinlets=2,
    numoutlets=1,
    id='obj-remote',
    # Persistent mapping is stored in saved_attribute_attributes
)

# The mapping workflow:
# 1. User clicks "Map" button on your device
# 2. Device enters mapping mode (listen for selected_parameter changes)
# 3. User clicks a parameter anywhere in Live
# 4. live.path captures the parameter's ID
# 5. ID is sent to live.remote~ or live.modulate~
# 6. Mapping persists when "Use Persistent Mapping" is enabled
```

### live.remote~ vs live.modulate~

| Feature | `live.remote~` | `live.modulate~` |
|---------|---------------|-----------------|
| Control type | **Absolute** — takes over the parameter | **Relative** — offsets from current value |
| Input range | Full parameter range (min to max) | -1 to 1 (mapped to parameter range) |
| User can still adjust | No — device has exclusive control | Yes — user sets base, modulation is offset |
| Best for | Complete parameter control, sequencers | LFOs, envelopes, subtle modulation |
| Undo history | Bypassed (no undo spam) | Bypassed (no undo spam) |

**For modulation effects, prefer `live.modulate~`** — it doesn't override the user's manual parameter setting.

### Pattern: Multi-Target Modulation (like Shaper/LFO)

To map one source to multiple targets (up to 8, like Ableton's own devices):

```python
# Create 8 mapping slots
for i in range(8):
    path = p.add('live.path')
    mod = p.add('live.modulate~')
    amount = p.add('*~ 1.0')  # Per-target amount control

    p.link(path, mod, outlet=0, inlet=1)   # ID
    p.link(lfo_source, amount)              # LFO signal
    p.link(amount, mod, outlet=0, inlet=0)  # Scaled signal to modulate

    # Amount dial per target
    dial = p.add_textbox('live.dial', ...)
    p.link(dial, amount, outlet=0, inlet=1)
```

---

## UI Design for M4L Devices

### Presentation Mode

M4L devices display in **Presentation Mode**. Every visible UI element needs:
- `"presentation": 1` — object is visible in presentation
- `"presentation_rect": [x, y, w, h]` — position/size in presentation view

### Standard Device Dimensions

| Element | Value |
|---------|-------|
| Device height | ~170 pixels (standard rack height) |
| Min width | ~200 pixels |
| Max practical width | ~600 pixels |
| Standard font | Arial, 10–12pt |
| Background | Match Live's theme (dark grays) |

### Color Scheme (Live 12 compatible)

```python
# Standard Live-compatible colors (RGBA, 0-1 range)
COLORS = {
    "bg_dark":      [0.2, 0.2, 0.2, 1.0],
    "bg_medium":    [0.3, 0.3, 0.3, 1.0],
    "text_light":   [0.9, 0.9, 0.9, 1.0],
    "text_dim":     [0.6, 0.6, 0.6, 1.0],
    "accent":       [0.4, 0.7, 1.0, 1.0],   # Blue accent
    "active":       [1.0, 0.6, 0.0, 1.0],   # Orange for active states
}
```

### Panel Background

Use `live.panel` for background rectangles:

```python
panel = p.add_textbox('live.panel',
    maxclass='live.panel',
    presentation=1,
    presentation_rect=[0, 0, 400, 170],
    bgcolor=[0.2, 0.2, 0.2, 1.0],
    border=0
)
```

### Labels with `live.comment`

```python
label = p.add_textbox('live.comment',
    maxclass='live.comment',
    text='"Rate"',
    presentation=1,
    presentation_rect=[10, 5, 60, 15],
    textcolor=[0.9, 0.9, 0.9, 1.0],
    fontsize=10.0
)
```

---

## Complete Example: MIDI CC LFO Modulator

A full working example that generates an LFO that can be mapped to any parameter in the Live set:

```python
from py2max import Patcher
import json
import struct

def create_lfo_modulator():
    p = Patcher('lfo_mod.maxpat',
        openinpresentation=1,
        devicewidth=350
    )

    # === MIDI Thru (REQUIRED) ===
    midiin = p.add('midiin')
    midiout = p.add('midiout')
    p.link(midiin, midiout)

    # === Device Init ===
    thisdevice = p.add('live.thisdevice')
    loadbang = p.add('loadbang')

    # === LFO Engine ===
    # Rate control (Hz)
    rate_dial = p.add_textbox('live.dial',
        maxclass='live.dial',
        varname='rate',
        parameter_enable=1,
        numinlets=1, numoutlets=2,
        outlettype=['', 'float'],
        patching_rect=[50, 100, 44, 47],
        presentation=1,
        presentation_rect=[20, 40, 44, 47],
        saved_attribute_attributes={
            "valueof": {
                "parameter_longname": "Rate",
                "parameter_shortname": "Rate",
                "parameter_type": 0,
                "parameter_unitstyle": 3,  # Hz
                "parameter_mmin": 0.01,
                "parameter_mmax": 20.0,
                "parameter_initial_enable": 1,
                "parameter_initial": [1.0],
                "parameter_modmode": 3,
                "parameter_invisible": 0
            }
        }
    )

    # LFO oscillator
    cycle = p.add('cycle~ 1')
    p.link(rate_dial, cycle)

    # Depth control
    depth_dial = p.add_textbox('live.dial',
        maxclass='live.dial',
        varname='depth',
        parameter_enable=1,
        numinlets=1, numoutlets=2,
        outlettype=['', 'float'],
        patching_rect=[120, 100, 44, 47],
        presentation=1,
        presentation_rect=[80, 40, 44, 47],
        saved_attribute_attributes={
            "valueof": {
                "parameter_longname": "Depth",
                "parameter_shortname": "Depth",
                "parameter_type": 0,
                "parameter_unitstyle": 5,  # %
                "parameter_mmin": 0.0,
                "parameter_mmax": 100.0,
                "parameter_initial_enable": 1,
                "parameter_initial": [50.0],
                "parameter_modmode": 3,
                "parameter_invisible": 0
            }
        }
    )

    # Scale LFO by depth (depth is 0-100, need 0-1)
    depth_scale = p.add('/ 100.')
    multiply = p.add('*~')
    p.link(depth_dial, depth_scale)
    p.link(cycle, multiply, outlet=0, inlet=0)
    p.link(depth_scale, multiply, outlet=0, inlet=1)

    # === Modulation Target ===
    target_path = p.add('live.path')
    modulate = p.add('live.modulate~')
    p.link(target_path, modulate, outlet=0, inlet=1)  # ID to modulate
    p.link(multiply, modulate, outlet=0, inlet=0)      # LFO signal

    # === Map Button ===
    # (Simplified — in practice you'd use live.path with
    #  "path live_set view selected_parameter" to capture clicks)

    p.save()
    return p

create_lfo_modulator()
```

---

## Parameter Naming Conventions

- **Long Name**: Full parameter name for automation lanes (e.g., "LFO Rate")
- **Short Name**: Abbreviated for device UI (e.g., "Rate")
- **Scripting Name / varname**: Internal ID for pattr/preset system (e.g., "lfo_rate")

All three should be set for every `live.*` parameter object. Long Names must be unique within a device.

---

## Avoiding Undo Spam

When controlling `live.*` objects internally (e.g., from an LFO), set the parameter visibility correctly:

- **Automated and Stored** (`parameter_invisible: 0`): For user-facing controls
- **Stored Only** (`parameter_invisible: 1`): For internal state that should save but not appear in automation
- **Not Stored** (`parameter_invisible: 2`): For transient internal values

If an internally-modulated parameter is set to "Automated and Stored", it will flood Live's undo history. Use a `live.remote~` or `live.modulate~` instead of directly setting `live.dial` values from within the patch.

---

## JavaScript in M4L (js object)

For complex logic, use the `js` object with the Live API JavaScript interface:

```python
# Add a js object
js_obj = p.add_textbox('js lfo_engine.js',
    maxclass='newobj',
    numinlets=2,
    numoutlets=2,
    outlettype=['', '']
)
```

The JavaScript file (`lfo_engine.js`) uses the `LiveAPI` class:

```javascript
// lfo_engine.js — Example: enumerate parameters on a device
var api = new LiveAPI();

function getDeviceParams(trackIdx, deviceIdx) {
    api.path = "live_set tracks " + trackIdx + " devices " + deviceIdx;
    var numParams = api.getcount("parameters");
    for (var i = 0; i < numParams; i++) {
        api.path = "live_set tracks " + trackIdx + " devices " + deviceIdx + " parameters " + i;
        var name = api.get("name");
        var min = api.get("min");
        var max = api.get("max");
        post("Param " + i + ": " + name + " [" + min + "-" + max + "]\n");
    }
}
```

---

## Build Script Template

A complete build script that generates a `.amxd` from a py2max patch:

```python
#!/usr/bin/env python3
"""Build script for M4L MIDI Effect devices."""

import json
import struct
import sys
from pathlib import Path
from py2max import Patcher

# ============================================================
# STEP 1: Generate the patch
# ============================================================
def build_patch():
    """Create the M4L patcher. Returns a Patcher object."""
    p = Patcher('temp.maxpat',
        openinpresentation=1,
        devicewidth=350
    )

    # MIDI thru
    midiin = p.add('midiin')
    midiout = p.add('midiout')
    p.link(midiin, midiout)

    # ... your device logic here ...

    return p

# ============================================================
# STEP 2: Convert to .amxd
# ============================================================
def maxpat_to_amxd(patcher, output_path, device_type='midi_effect',
                   template_path=None):
    """
    Convert a py2max Patcher to .amxd format.

    Args:
        patcher: py2max Patcher object
        output_path: where to save the .amxd
        device_type: 'midi_effect', 'audio_effect', or 'instrument'
        template_path: optional path to a template .amxd file
    """
    # Get the patcher JSON
    patcher.save()
    with open(patcher.path, 'r') as f:
        patch_json = f.read()

    json_bytes = patch_json.encode('utf-8')

    if template_path and Path(template_path).exists():
        # Template approach (preferred)
        with open(template_path, 'rb') as f:
            template_data = f.read()
        orig_len = struct.unpack_from('<I', template_data, 28)[0]
        header = bytearray(template_data[:32])
        footer = template_data[32 + orig_len:]
        struct.pack_into('<I', header, 28, len(json_bytes))

        with open(output_path, 'wb') as f:
            f.write(bytes(header))
            f.write(json_bytes)
            f.write(footer)
    else:
        # Direct generation (may not work with all Live versions)
        magic = {
            'midi_effect':  b'mmpf',
            'audio_effect': b'ampf',
            'instrument':   b'impf',
        }
        header = bytearray(32)
        header[0:4] = magic[device_type]
        struct.pack_into('<I', header, 28, len(json_bytes))

        with open(output_path, 'wb') as f:
            f.write(bytes(header))
            f.write(json_bytes)

    print(f"Created {output_path} ({len(json_bytes)} bytes JSON)")

# ============================================================
# Main
# ============================================================
if __name__ == '__main__':
    p = build_patch()
    maxpat_to_amxd(
        p,
        'My_LFO_Modulator.amxd',
        device_type='midi_effect',
        template_path='templates/midi_effect_template.amxd'  # optional
    )
```

---

## Creating Template .amxd Files

To create template files for the build script:

1. Open Ableton Live
2. In the browser, go to Max for Live → Max MIDI Effect (or Audio Effect, or Instrument)
3. Drag the empty device onto a track
4. Click the device's save button
5. Save as `midi_effect_template.amxd` (etc.)
6. These minimal empty devices serve as binary-correct templates

Store templates in a `templates/` directory in your project.

---

## Testing Workflow

1. **Generate** the `.amxd` file using your build script
2. **Copy** to Live's User Library:
   - macOS: `~/Music/Ableton/User Library/Presets/MIDI Effects/Max MIDI Effect/`
   - Windows: `\Users\<user>\Documents\Ableton\User Library\Presets\MIDI Effects\Max MIDI Effect\`
3. **Drag** the device onto a MIDI track in Live
4. **Test** MIDI passthrough, parameter automation, and modulation mapping
5. **Iterate** — regenerate and reload (close/reopen the device in Live to pick up changes)

---

## Common Pitfalls

| Issue | Solution |
|-------|----------|
| Device doesn't load in Live | Check binary header magic bytes match device type |
| MIDI doesn't pass through | Ensure `midiin` → `midiout` connection exists |
| Parameters don't save with set | Use `live.*` UI objects, not standard Max objects |
| Undo history floods | Don't automate "Automated and Stored" params internally; use `live.remote~` |
| Modulation doesn't work | Set `parameter_modmode` to non-zero value on target params |
| Device crashes on load | Validate JSON structure; check `numinlets`/`numoutlets` match connections |
| `---` prefix needed for buffers | Use `---buffername` to scope buffers to device instance |
| Parameters show as "live.dial[1]" | Set `parameter_longname` and `parameter_shortname` |
| Device too wide/tall | Set `devicewidth` in patcher properties; keep height ~170px |
| Mapping doesn't persist | Enable "Use Persistent Mapping" on `live.remote~` / `live.modulate~` |

---

## File Organization

```
my-m4l-project/
├── CLAUDE.md              ← This file
├── build.py               ← Build script
├── templates/
│   ├── midi_effect_template.amxd
│   ├── audio_effect_template.amxd
│   └── instrument_template.amxd
├── devices/
│   ├── lfo_modulator.py   ← Device-specific py2max code
│   ├── velocity_curve.py
│   └── midi_harmonizer.py
├── js/                    ← JavaScript files for js objects
│   └── param_scanner.js
├── output/                ← Generated .amxd files
│   ├── LFO_Modulator.amxd
│   └── Velocity_Curve.amxd
└── tests/
    └── test_devices.py    ← Validate JSON structure
```

---

## Reference Links

- [py2max GitHub](https://github.com/shakfu/py2max) — Python library for .maxpat generation
- [Live Object Model (LOM)](https://docs.cycling74.com/max8/vignettes/live_object_model) — Complete hierarchy reference
- [Live API Overview](https://docs.cycling74.com/max8/vignettes/live_api_overview) — How to use live.path, live.object, etc.
- [Creating MIDI Effects](https://docs.cycling74.com/max8/vignettes/live_midieffects) — Official M4L MIDI effect guide
- [Device Parameters](https://docs.cycling74.com/max8/vignettes/live_parameters) — Parameter types, modulation modes
- [M4L Production Guidelines](https://github.com/Ableton/maxdevtools/blob/main/m4l-production-guidelines/m4l-production-guidelines.md) — Ableton's official best practices
- [live.modulate~ Reference](https://docs.cycling74.com/max8/refpages/live.modulate~) — Signal-rate modulation
- [live.remote~ Reference](https://docs.cycling74.com/max8/refpages/live.remote~) — Absolute parameter control
