# Butterfly Chaos — Manual

**Lorenz Attractor Modulation for Ableton Live**

Butterfly Chaos is a Max for Live MIDI effect that uses the Lorenz strange attractor — the mathematical system behind the "butterfly effect" — to generate three channels of chaotic, never-repeating modulation. Map each axis (X, Y, Z) to any parameter in your Live set for organic, evolving movement that no LFO or random source can replicate.

---

## Installation

**Frozen device (single file):** Drop `Butterfly Chaos.amxd` into your User Library:
`~/Music/Ableton/User Library/Presets/MIDI Effects/Max MIDI Effect/`

**Unfrozen device (three files):** Place all three files in the same folder within the path above:
- `Butterfly Chaos.amxd`
- `butterfly_chaos.js`
- `butterfly_vis.js`

In Live's browser, navigate to **MIDI Effects > Max MIDI Effect** and drag **Butterfly Chaos** onto any MIDI track.

The device passes all MIDI through unmodified — it only generates modulation.

---

## Interface Overview

```
+-------------------------------------------------------------------+
| BUTTERFLY CHAOS                                    [Reset]        |
|                                          [Spd/Hz]                 |
| X Y Z |                          | σ    ρ    β    Spd  Smo       |
| | | | |    3D Visualization      |                                |
| | | | |                          | Mapping ─────────────────────  |
| | | | |    (Lorenz attractor     | X [100] [Map X] Filter Freq   |
| | | | |     trail rendering)     | Y [100] [Map Y] Reverb Decay  |
| | | | |                          | Z [100] [Map Z] ---           |
|         Lorenz Attractor Modulation                               |
+-------------------------------------------------------------------+
```

### Left Section
- **Title bar** — "BUTTERFLY CHAOS" with Reset button and Spd/Hz toggle above the Speed dial
- **Output meters** — Three vertical multisliders showing the real-time normalized output of each axis (X, Y, Z), left to right
- **3D Visualization** — An isometric projection of the Lorenz attractor trail, color-coded by altitude (Z). The current position is shown as a bright dot. The trail fades over time, showing ~600 recent positions

### Right Section
- **Lorenz parameter dials** — Five dials controlling the attractor's behavior
- **Mapping section** — Three rows (X, Y, Z) for mapping each axis to a Live parameter

---

## Controls

### Lorenz Parameters

These dials control the mathematical constants of the Lorenz system. The default values produce the classic butterfly-shaped attractor.

| Dial | Parameter | Range | Default | Effect |
|------|-----------|-------|---------|--------|
| **σ** | Sigma | 1 – 30 | 10.0 | Coupling strength between X and Y. Higher values make the system more responsive |
| **ρ** | Rho | 1 – 60 | 28.0 | Drives the system's energy. Below ~24.7 the attractor collapses to fixed points; above, it's chaotic. Higher values widen the attractor's wings |
| **β** | Beta | 0.1 – 10 | 2.667 | Damping factor on the Z axis. Lower values let Z swing higher |
| **Spd** | Speed | 0.01 – 5.0 | 1.0 | How fast the system evolves. 1.0 is real-time; 0.1 is slow drift; 5.0 is rapid flutter. In Hz mode this dial maps exponentially to frequency (see below) |
| **Smo** | Smooth | 0 – 0.99 | 0.3 | Low-pass smoothing on the output. 0 = raw (jittery), 0.99 = very sluggish. Useful for taming fast modulation into slower gestures |

**Quick presets to try:**
- Classic butterfly: σ=10, ρ=28, β=2.667 (defaults)
- Slow drift: Speed 0.2, Smooth 0.7
- Nervous flutter: Speed 3.0, Smooth 0.0
- Edge of chaos: ρ=24 (near the bifurcation point — the system hesitates between order and chaos)
- Wide swings: ρ=50, σ=15

### Spd / Hz Toggle

Sits directly above the Speed dial. Switches between two speed modes:

**Spd (default)** — The Speed dial works as a direct multiplier (0.01–5.0). 1.0 is real-time, 5.0 is five times faster.

**Hz** — The Speed dial maps exponentially to a frequency in Hz, pushing the attractor into audio-rate territory:

| Dial Position | Frequency |
|---------------|-----------|
| 0 | 0.1 Hz |
| 1 | 1 Hz |
| 2 | 10 Hz |
| 3 | 100 Hz |
| 4 | 1,000 Hz |
| 5 | 10,000 Hz |

At audio rates, the chaotic modulation becomes so fast that it affects the *timbre* of the mapped parameter rather than producing audible parameter sweeps. This creates gritty, organic textures — particularly effective on filter cutoff, distortion drive, or granular parameters.

When you toggle back to Spd, the dial stays at its current position and is interpreted as the normal 0–5 speed multiplier again.

### Reset

Resets the attractor to its initial position near the origin (with a tiny random offset to ensure it enters the attractor). The smoothed outputs return to center (0.5). The visualization clears and the trail begins fresh.

---

## Mapping Parameters

Each axis of the Lorenz attractor (X, Y, Z) can be independently mapped to any parameter in your Live set.

### How to Map

1. Click **Map X**, **Map Y**, or **Map Z** — the button enters mapping mode
2. Click any parameter anywhere in Live (a knob, slider, fader, send amount, etc.)
3. The mapping is captured. The parameter name appears next to the button
4. The axis now continuously modulates that parameter

### How to Unmap

Click the **Map** button for an axis that is already mapped. The mapping clears and the destination shows "---".

### Amount Controls

Each axis has a number box (0–100) that scales its modulation depth:
- **100** = full range (the attractor's output spans the parameter's entire min–max range)
- **50** = half range (modulation stays closer to center)
- **0** = no modulation (axis is effectively muted)

The amount controls are automatable — you can use Live's automation to fade modulation depth in and out over time.

### What gets modulated

The X, Y, and Z outputs are normalized to 0–1 and then scaled to the target parameter's full range. This means:
- A filter cutoff mapped to X will sweep across its entire range
- A send amount mapped to Y will go from silent to full send
- Use the Amount control to limit the range if full-scale modulation is too extreme

### Mapping ideas

| Mapping | Character |
|---------|-----------|
| X → Filter Cutoff | Unpredictable timbral shifts |
| Y → Reverb Dry/Wet | Space that breathes and contracts |
| Z → Delay Feedback | Cascading echoes that build and retreat |
| X → Pan, Y → Volume | Spatial movement through the stereo field |
| X,Y,Z → Three sends | A sound that drifts between three effect worlds |
| Z → Distortion Drive | The Z axis has a distinctive asymmetric shape — drive builds gradually then drops |

---

## The Lorenz Attractor

The Lorenz system is a set of three coupled differential equations discovered by meteorologist Edward Lorenz in 1963 while modeling atmospheric convection:

```
dx/dt = σ(y − x)
dy/dt = x(ρ − z) − y
dz/dt = xy − βz
```

The system is **deterministic** (no randomness) but **chaotic** — infinitesimally close starting points diverge exponentially over time. The trajectory never repeats and never settles into a periodic orbit, yet it's confined to a bounded region of space shaped like a butterfly's wings.

### Axis characteristics

Each axis has a distinct modulation character:

- **X axis** — Swings symmetrically between the two "wings" of the attractor. Produces the most dramatic jumps as the trajectory flips from one lobe to the other
- **Y axis** — Similar range to X but slightly phase-shifted. Correlates with X during smooth arcs but diverges during wing transitions
- **Z axis** — Always positive, with an asymmetric shape. Rises gradually as the trajectory spirals outward on a wing, then dips as it crosses to the other wing. Naturally suited to parameters where you want slow builds with sudden drops

---

## Tips

- **All parameters are automatable** in Live. Automate Speed for sections that shift between slow evolution and rapid chaos. Automate Amount to bring modulation in and out.
- **Perturb is your friend.** The attractor will always produce interesting motion, but if you want a sudden departure from the current trajectory, hit Perturb.
- **Low Speed + High Smooth** creates glacial modulation — parameters drift over minutes. Good for ambient textures.
- **High Speed + Low Smooth** creates nervous, twitchy modulation. Good for glitchy or industrial textures.
- **Hz mode** turns the attractor into a chaotic audio-rate modulation source. Try mapping to filter cutoff at 100–1000 Hz for aggressive, living distortion effects.
- **Rho is the most dramatic parameter.** Sweep it slowly from 20 to 40 and listen to the system transition from stable to chaotic and back.
- **Map the same axis to multiple parameters** across different tracks by placing multiple instances of Butterfly Chaos and setting them to similar Lorenz parameters — they'll track closely but diverge over time due to floating-point differences.
- **The visualization is not decorative** — it shows you exactly where the attractor is and where it's been. Learn to read the wings and you'll anticipate the modulation.

---

## Technical Details

- **Update rate:** 50 Hz (20ms metro)
- **Engine:** JavaScript Lorenz integrator with adaptive sub-stepping at higher speeds
- **Normalization:** X: ±25, Y: ±30, Z: 0–55 (empirical bounds for the standard attractor)
- **MIDI:** Full passthrough (midiin → midiout). The device does not generate or modify any MIDI data
- **Parameter control:** Uses LiveAPI `set("value")` for mapped parameters
- **Visualization:** JSUI with isometric projection, 600-point trail buffer, Z-based color mapping (cool blue at low Z, warm orange at high Z)

---

*Butterfly Chaos by Ryan La Roche*
