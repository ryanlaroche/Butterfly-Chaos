/*
    Butterfly Chaos - Lorenz Attractor JSUI Visualization
*/

autowatch = 1;
inlets = 1;
outlets = 1;
mgraphics.init();
mgraphics.relative_coords = 0;
mgraphics.autofill = 0;

var trail = [];
var max_trail = 600;
var angle = 0.55;

post("butterfly_vis.js loaded\n");

function paint() {
    var w = mgraphics.size[0];
    var h = mgraphics.size[1];

    // Dark background
    mgraphics.set_source_rgba(0.05, 0.05, 0.09, 1.0);
    mgraphics.rectangle(0, 0, w, h);
    mgraphics.fill();

    // Visible border so we know paint() runs
    mgraphics.set_source_rgba(0.25, 0.2, 0.4, 0.8);
    mgraphics.set_line_width(1);
    mgraphics.rectangle(0.5, 0.5, w - 1, h - 1);
    mgraphics.stroke();

    // Crosshair guides
    mgraphics.set_source_rgba(0.15, 0.13, 0.25, 0.4);
    mgraphics.set_line_width(0.5);
    mgraphics.move_to(w * 0.5, 0);
    mgraphics.line_to(w * 0.5, h);
    mgraphics.stroke();
    mgraphics.move_to(0, h * 0.5);
    mgraphics.line_to(w, h * 0.5);
    mgraphics.stroke();

    if (trail.length < 2) {
        // "Waiting" text
        mgraphics.set_source_rgba(0.4, 0.35, 0.6, 0.5);
        mgraphics.select_font_face("Arial");
        mgraphics.set_font_size(10);
        mgraphics.move_to(w * 0.5 - 30, h * 0.5 + 4);
        mgraphics.show_text("waiting...");
        return;
    }

    for (var i = 1; i < trail.length; i++) {
        var alpha = (i / trail.length) * 0.85;
        var p0 = project(trail[i - 1], w, h);
        var p1 = project(trail[i], w, h);
        var z_n = clamp(trail[i][2] / 50.0, 0.0, 1.0);
        mgraphics.set_source_rgba(
            0.4 + 0.6 * z_n,
            0.15 + 0.45 * (1.0 - z_n),
            0.85 - 0.35 * z_n,
            alpha
        );
        mgraphics.set_line_width(0.6 + alpha * 1.2);
        mgraphics.move_to(p0[0], p0[1]);
        mgraphics.line_to(p1[0], p1[1]);
        mgraphics.stroke();
    }

    var last = project(trail[trail.length - 1], w, h);
    mgraphics.set_source_rgba(1.0, 1.0, 1.0, 0.3);
    mgraphics.arc(last[0], last[1], 5, 0, Math.PI * 2);
    mgraphics.fill();
    mgraphics.set_source_rgba(1.0, 1.0, 1.0, 0.9);
    mgraphics.arc(last[0], last[1], 2, 0, Math.PI * 2);
    mgraphics.fill();
}

function project(p, w, h) {
    var ca = Math.cos(angle);
    var sa = Math.sin(angle);
    var px = p[0] * ca - p[1] * sa;
    // Center Z around 27 (the attractor's midpoint) so it sits in the middle
    var py = -(p[2] - 27.0) + (p[0] * sa + p[1] * ca) * 0.3;
    var scale = Math.min(w, h) / 80.0;
    return [w * 0.5 + px * scale, h * 0.5 + py * scale];
}

// Called via patchline: outlet(1, "coords", x, y, z) -> jsui
function coords(cx, cy, cz) {
    if (trail.length < 3) post("VIS: coords received: " + cx + " " + cy + " " + cz + "\n");
    trail.push([cx, cy, cz]);
    if (trail.length > max_trail) trail.shift();
    mgraphics.redraw();
}

// Also accept data via patchline as list
function list() {
    var a = arrayfromargs(arguments);
    if (a.length >= 3) {
        trail.push([a[0], a[1], a[2]]);
        if (trail.length > max_trail) trail.shift();
        mgraphics.redraw();
    }
}

function anything() {
    var a = arrayfromargs(messagename, arguments);
    var vals = [];
    for (var i = 0; i < a.length; i++) {
        var v = parseFloat(a[i]);
        if (!isNaN(v)) vals.push(v);
    }
    if (vals.length >= 3) {
        trail.push([vals[0], vals[1], vals[2]]);
        if (trail.length > max_trail) trail.shift();
        mgraphics.redraw();
    }
}

function msg_float(v) {
    // single float - ignore
}

function bang() { mgraphics.redraw(); }

function clear() {
    trail = [];
    mgraphics.redraw();
}

function loadbang() {
    post("butterfly_vis.js loadbang\n");
    mgraphics.redraw();
}

function clamp(v, lo, hi) {
    return Math.min(hi, Math.max(lo, v));
}
