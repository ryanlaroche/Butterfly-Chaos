/*
    Butterfly Chaos - Lorenz Attractor Engine
    Max for Live MIDI Effect

    Computes the Lorenz system:
        dx/dt = sigma * (y - x)
        dy/dt = x * (rho - z) - y
        dz/dt = x * y - beta * z

    Outputs normalized X, Y, Z values (0.0 - 1.0) for modulation mapping.
*/

inlets = 1;
outlets = 4; // 0: X normalized, 1: Y normalized, 2: Z normalized, 3: raw [x,y,z] for viz

// Lorenz parameters
var sigma = 10.0;
var rho = 28.0;
var beta = 8.0 / 3.0;

// Integration
var dt = 0.005;
var speed = 1.0;

// State
var x = 0.1;
var y = 0.0;
var z = 0.0;

// Normalization ranges (empirical bounds for standard Lorenz)
var x_min = -25.0, x_max = 25.0;
var y_min = -30.0, y_max = 30.0;
var z_min = 0.0,   z_max = 55.0;

// Smoothing
var smooth_x = 0.0, smooth_y = 0.0, smooth_z = 0.0;
var smoothing = 0.3;

// Output enable
var running = 0;

// Amount controls (0.0 - 1.0) for each axis
var amount_x = 1.0;
var amount_y = 1.0;
var amount_z = 1.0;

// Center offset for bipolar modulation
var center_x = 0.5;
var center_y = 0.5;
var center_z = 0.5;

function bang() {
    if (!running) return;

    var steps = Math.max(1, Math.round(speed * 4));
    var step_dt = dt * speed / steps;

    for (var i = 0; i < steps; i++) {
        var dx = sigma * (y - x);
        var dy = x * (rho - z) - y;
        var dz = x * y - beta * z;

        x += dx * step_dt;
        y += dy * step_dt;
        z += dz * step_dt;

        // Catch NaN or divergence - reset
        if (isNaN(x) || isNaN(y) || isNaN(z) ||
            Math.abs(x) > 1000 || Math.abs(y) > 1000 || Math.abs(z) > 1000) {
            x = 0.1 + Math.random() * 0.01;
            y = 0.0;
            z = 0.0;
        }
    }

    // Normalize to 0.0 - 1.0
    var norm_x = clamp((x - x_min) / (x_max - x_min), 0.0, 1.0);
    var norm_y = clamp((y - y_min) / (y_max - y_min), 0.0, 1.0);
    var norm_z = clamp((z - z_min) / (z_max - z_min), 0.0, 1.0);

    // Apply smoothing
    smooth_x = smooth_x + (norm_x - smooth_x) * (1.0 - smoothing);
    smooth_y = smooth_y + (norm_y - smooth_y) * (1.0 - smoothing);
    smooth_z = smooth_z + (norm_z - smooth_z) * (1.0 - smoothing);

    // Apply amount and center offset
    var out_x = center_x + (smooth_x - 0.5) * amount_x;
    var out_y = center_y + (smooth_y - 0.5) * amount_y;
    var out_z = center_z + (smooth_z - 0.5) * amount_z;

    out_x = clamp(out_x, 0.0, 1.0);
    out_y = clamp(out_y, 0.0, 1.0);
    out_z = clamp(out_z, 0.0, 1.0);

    // Output raw coords for visualization (outlet 3)
    outlet(3, x, y, z);

    // Output normalized values (outlets 0-2)
    outlet(2, out_z);
    outlet(1, out_y);
    outlet(0, out_x);
}

function start() {
    running = 1;
}

function stop() {
    running = 0;
}

function toggle(v) {
    running = v ? 1 : 0;
}

function reset() {
    x = 0.1 + Math.random() * 0.01;
    y = 0.0;
    z = 0.0;
    smooth_x = 0.5;
    smooth_y = 0.5;
    smooth_z = 0.5;
}

function perturb() {
    // Butterfly effect - tiny perturbation causes divergence
    x += (Math.random() - 0.5) * 0.001;
    y += (Math.random() - 0.5) * 0.001;
    z += (Math.random() - 0.5) * 0.001;
}

// Parameter setters
function set_sigma(v) { sigma = v; }
function set_rho(v) { rho = v; }
function set_beta(v) { beta = v; }
function set_speed(v) { speed = Math.max(0.01, v); }
function set_smoothing(v) { smoothing = clamp(v, 0.0, 0.99); }
function set_amount_x(v) { amount_x = clamp(v, 0.0, 1.0); }
function set_amount_y(v) { amount_y = clamp(v, 0.0, 1.0); }
function set_amount_z(v) { amount_z = clamp(v, 0.0, 1.0); }

function msg_int(v) {
    toggle(v);
}

function clamp(val, lo, hi) {
    return Math.min(hi, Math.max(lo, val));
}
