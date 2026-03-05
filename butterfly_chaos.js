/*
    Butterfly Chaos - Combined Lorenz Engine + LiveAPI Mapper
    Single JS file for Max for Live MIDI Effect

    Lorenz system: dx/dt = sigma(y-x), dy/dt = x(rho-z)-y, dz/dt = xy-beta*z
    Maps X, Y, Z outputs to any Live parameter via LiveAPI.
*/

autowatch = 1;
inlets = 1;
outlets = 3;  // 0=normalized XYZ, 1=coords for JSUI, 2=dest names

// --- Lorenz state ---
var sigma = 10.0;
var rho = 28.0;
var beta = 8.0 / 3.0;
var dt = 0.005;
var speed = 1.0;
var hz_mode = 0;
var frequency = 1.0;
var x = 0.1, y = 0.0, z = 0.0;
var smooth_x = 0.5, smooth_y = 0.5, smooth_z = 0.5;
var smoothing = 0.3;
var amount = [1.0, 1.0, 1.0];
var running = 1;  // Start running immediately

// Normalization bounds (empirical for standard Lorenz attractor)
var x_min = -25.0, x_max = 25.0;
var y_min = -30.0, y_max = 30.0;
var z_min = 0.0, z_max = 55.0;

// --- Mapping state ---
var mapping_slot = -1;
var param_ids = [0, 0, 0];
var param_names = ["---", "---", "---"];
var param_apis = [null, null, null];
var view_api = null;
var ignore_param_id = 0;
var tick_count = 0;

post("butterfly_chaos.js loaded\n");

// ============================================================
// Catch-all: log ANY message the JS receives for debugging
// ============================================================
function anything() {
    var a = arrayfromargs(messagename, arguments);
    post("BC: anything received: " + a.join(" ") + "\n");
}

// ============================================================
// Robust ID parser — handles all LiveAPI.get() return formats:
//   string "id 42", array ["id", 42], array ["id", "42"], etc.
// ============================================================
function extract_id(val) {
    if (!val) return 0;

    // String format: "id 42"
    if (typeof val === "string") {
        var parts = val.split(" ");
        for (var i = 0; i < parts.length; i++) {
            var n = parseInt(parts[i]);
            if (!isNaN(n) && n > 0) return n;
        }
        return 0;
    }

    // Array format: ["id", 42] or ["id", "42"]
    if (typeof val === "object" && val.length !== undefined) {
        for (var j = 0; j < val.length; j++) {
            var v = parseInt(val[j]);
            if (!isNaN(v) && v > 0) return v;
        }
    }

    // Number
    var direct = parseInt(val);
    if (!isNaN(direct) && direct > 0) return direct;

    return 0;
}

// ============================================================
// Main tick (called by metro)
// ============================================================
function bang() {
    tick_count++;

    // Heartbeat log every 2 seconds (100 ticks at 20ms)
    if (tick_count % 100 === 1) {
        post("BC: heartbeat tick=" + tick_count + " running=" + running + " mapping=" + mapping_slot + "\n");
    }

    // Poll for mapping when in mapping mode
    if (mapping_slot >= 0) {
        poll_selected_param();
    }

    // Only compute Lorenz if running
    if (!running) return;

    // In Hz mode, speed dial value is Hz frequency; otherwise clamp to original 0-5 range
    var effective_speed;
    if (hz_mode) {
        effective_speed = frequency * 6.0;
    } else {
        effective_speed = Math.min(speed, 5.0);
    }
    var steps = Math.max(1, Math.min(200, Math.round(effective_speed * 4)));
    var step_dt = dt * effective_speed / steps;

    for (var i = 0; i < steps; i++) {
        var dx_dt = sigma * (y - x);
        var dy_dt = x * (rho - z) - y;
        var dz_dt = x * y - beta * z;

        x += dx_dt * step_dt;
        y += dy_dt * step_dt;
        z += dz_dt * step_dt;

        if (isNaN(x) || isNaN(y) || isNaN(z) ||
            Math.abs(x) > 1000 || Math.abs(y) > 1000 || Math.abs(z) > 1000) {
            x = 0.1 + Math.random() * 0.01;
            y = 0.0;
            z = 0.0;
        }
    }

    // Normalize to 0-1
    var nx = clamp((x - x_min) / (x_max - x_min), 0.0, 1.0);
    var ny = clamp((y - y_min) / (y_max - y_min), 0.0, 1.0);
    var nz = clamp((z - z_min) / (z_max - z_min), 0.0, 1.0);

    // Smooth
    smooth_x += (nx - smooth_x) * (1.0 - smoothing);
    smooth_y += (ny - smooth_y) * (1.0 - smoothing);
    smooth_z += (nz - smooth_z) * (1.0 - smoothing);

    // Apply amount (0=centered at 0.5, 1=full range)
    var ox = clamp(0.5 + (smooth_x - 0.5) * amount[0], 0.0, 1.0);
    var oy = clamp(0.5 + (smooth_y - 0.5) * amount[1], 0.0, 1.0);
    var oz = clamp(0.5 + (smooth_z - 0.5) * amount[2], 0.0, 1.0);

    // Send to mapped parameters
    send_to_param(0, ox);
    send_to_param(1, oy);
    send_to_param(2, oz);

    // Outlet 1: raw coords to JSUI (named message calls coords() directly)
    outlet(1, "coords", x, y, z);

    // Outlet 0: normalized values for multisliders
    outlet(0, ox, oy, oz);
}

// ============================================================
// Mapping: poll selected_parameter
// ============================================================
function poll_selected_param() {
    try {
        if (!view_api) {
            view_api = new LiveAPI(null, "live_set view");
        }

        var sel = view_api.get("selected_parameter");
        var new_id = extract_id(sel);

        if (new_id <= 0) return;
        if (new_id === ignore_param_id) return;

        post("BC: captured param id=" + new_id + "\n");
        complete_mapping(new_id);
    } catch(e) {
        post("BC: poll error - " + e.message + "\n");
    }
}

// ============================================================
// Complete a mapping
// ============================================================
function complete_mapping(param_id) {
    var slot = mapping_slot;
    if (slot < 0 || slot > 2) return;

    param_ids[slot] = param_id;
    param_apis[slot] = new LiveAPI(null, "id " + param_id);

    // Get parameter name
    try {
        var raw_name = param_apis[slot].get("name");
        if (raw_name) {
            param_names[slot] = raw_name.toString().replace(/,/g, "");
        } else {
            param_names[slot] = "param";
        }
    } catch(e) {
        param_names[slot] = "param";
    }

    // Send dest name through outlet 2 (slot_index name)
    outlet(2, "dest", slot, param_names[slot]);

    post("BC: " + ["X", "Y", "Z"][slot] + " -> " + param_names[slot] + " (id " + param_id + ")\n");

    mapping_slot = -1;
    ignore_param_id = 0;
}

// ============================================================
// Send normalized value to mapped parameter
// ============================================================
function send_to_param(slot, norm_val) {
    if (!param_apis[slot] || param_ids[slot] <= 0) return;
    try {
        var p = param_apis[slot];
        var min_v = parseFloat(p.get("min"));
        var max_v = parseFloat(p.get("max"));
        if (isNaN(min_v) || isNaN(max_v)) return;
        var val = min_v + norm_val * (max_v - min_v);
        p.set("value", val);
    } catch(e) {
        // Parameter became invalid — clear mapping
        param_apis[slot] = null;
        param_ids[slot] = 0;
        param_names[slot] = "---";
        outlet(2, "dest", slot, "---");
    }
}

// ============================================================
// Mapping controls
// ============================================================
function start_map(slot) {
    slot = Math.floor(slot);
    if (slot < 0 || slot > 2) return;

    // If already mapped, unmap it
    if (param_ids[slot] > 0) {
        clear_map(slot);
        return;
    }

    // If already in mapping mode for this slot, cancel
    if (mapping_slot === slot) {
        cancel_map();
        return;
    }

    mapping_slot = slot;

    // Create fresh view API
    view_api = new LiveAPI(null, "live_set view");

    // Capture current selected_parameter to ignore it
    // (prevents self-mapping to the Map button we just clicked)
    try {
        var sel = view_api.get("selected_parameter");
        ignore_param_id = extract_id(sel);
    } catch(e) {
        ignore_param_id = 0;
    }

    post("BC: mapping slot " + slot + " (ignoring id=" + ignore_param_id + ") — click a parameter\n");
}

function cancel_map() {
    mapping_slot = -1;
    ignore_param_id = 0;
    post("BC: mapping cancelled\n");
}

function map_id(param_id) {
    if (mapping_slot < 0) return;
    param_id = parseInt(param_id);
    if (isNaN(param_id) || param_id <= 0) return;
    complete_mapping(param_id);
}

function id(param_id) {
    map_id(param_id);
}

function clear_map(slot) {
    slot = Math.floor(slot);
    if (slot < 0 || slot > 2) return;
    param_ids[slot] = 0;
    param_apis[slot] = null;
    param_names[slot] = "---";
    outlet(2, "dest", slot, "---");
    post("BC: cleared " + ["X", "Y", "Z"][slot] + " mapping\n");
}

// ============================================================
// Controls
// ============================================================
function toggle(v) {
    running = v ? 1 : 0;
    post("BC: running=" + running + "\n");
}
function msg_int(v) {
    post("BC: msg_int received: " + v + "\n");
    toggle(v);
}

function start() { running = 1; }
function stop() { running = 0; }

function reset() {
    x = 0.1 + Math.random() * 0.01;
    y = 0.0;
    z = 0.0;
    smooth_x = 0.5;
    smooth_y = 0.5;
    smooth_z = 0.5;
}

function perturb() {
    // Still callable via message, just no dedicated button anymore
    x += (Math.random() - 0.5) * 0.001;
    y += (Math.random() - 0.5) * 0.001;
    z += (Math.random() - 0.5) * 0.001;
}

function set_sigma(v) { sigma = v; }
function set_rho(v) { rho = v; }
function set_beta(v) { beta = v; }
function set_speed(v) {
    speed = Math.max(0.01, v);
    // In Hz mode, map 0-5 dial exponentially to Hz:
    // 0→0.1, 1→1, 2→10, 3→100, 4→1000, 5→10000
    if (hz_mode) {
        frequency = Math.pow(10, speed - 1.0);
    }
}
function set_hz_mode(v) {
    hz_mode = v ? 1 : 0;
    post("BC: Hz mode " + (hz_mode ? "ON" : "OFF") + "\n");
    // Recalculate frequency from current dial position
    if (hz_mode) {
        frequency = Math.pow(10, speed - 1.0);
    }
}
function set_smoothing(v) { smoothing = clamp(v, 0.0, 0.99); }
function set_amount_x(v) { amount[0] = clamp(v / 100.0, 0.0, 1.0); }
function set_amount_y(v) { amount[1] = clamp(v / 100.0, 0.0, 1.0); }
function set_amount_z(v) { amount[2] = clamp(v / 100.0, 0.0, 1.0); }

function clamp(val, lo, hi) {
    return Math.min(hi, Math.max(lo, val));
}
