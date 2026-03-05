/*
    Butterfly Chaos - Lorenz Attractor 3D Visualization
    JSUI script for Max for Live (compact layout)

    Renders the Lorenz attractor with trails, axis coloring,
    and rotation. Shows X (red), Y (green), Z (blue) bar meters.
*/

mgraphics.init();
mgraphics.relative_coords = 0;
mgraphics.autofill = 0;

// Canvas size - compact for Live device view
var width = 160;
var height = 148;

// Trail buffer
var trail_max = 400;
var trail_x = [];
var trail_y = [];
var trail_z = [];
var trail_idx = 0;
var trail_count = 0;

// Current position
var cur_x = 0, cur_y = 0, cur_z = 0;

// Normalized outputs for bar display
var norm_x = 0.5, norm_y = 0.5, norm_z = 0.5;

// 3D rotation
var rot_y = 0.4;
var rot_x = 0.3;
var auto_rotate = 1;
var rot_speed = 0.002;

// Colors
var bg_r = 0.08, bg_g = 0.08, bg_b = 0.12;
var x_color = [0.95, 0.3, 0.3, 1.0];
var y_color = [0.3, 0.95, 0.4, 1.0];
var z_color = [0.3, 0.5, 0.95, 1.0];
var trail_color = [0.6, 0.55, 0.9, 0.7];

// Mouse drag
var dragging = 0;
var last_mx = 0, last_my = 0;

function loadbang() {
    for (var i = 0; i < trail_max; i++) {
        trail_x[i] = 0;
        trail_y[i] = 0;
        trail_z[i] = 0;
    }
}

function msg_float(v) {
}

function list(raw_x, raw_y, raw_z) {
    cur_x = raw_x;
    cur_y = raw_y;
    cur_z = raw_z;

    trail_x[trail_idx] = raw_x;
    trail_y[trail_idx] = raw_y;
    trail_z[trail_idx] = raw_z;
    trail_idx = (trail_idx + 1) % trail_max;
    if (trail_count < trail_max) trail_count++;

    mgraphics.redraw();
}

function set_norm(axis, val) {
    if (axis == 0) norm_x = val;
    else if (axis == 1) norm_y = val;
    else if (axis == 2) norm_z = val;
}

function project(px, py, pz) {
    var sx = px / 25.0;
    var sy = py / 30.0;
    var sz = (pz - 25.0) / 25.0;

    var cos_ry = Math.cos(rot_y);
    var sin_ry = Math.sin(rot_y);
    var rx = sx * cos_ry - sz * sin_ry;
    var rz = sx * sin_ry + sz * cos_ry;
    var ry = sy;

    var cos_rx = Math.cos(rot_x);
    var sin_rx = Math.sin(rot_x);
    var fy = ry * cos_rx - rz * sin_rx;
    var fz = ry * sin_rx + rz * cos_rx;

    // Adaptive scale based on canvas size
    var scale = Math.min(width, height) * 0.42;
    var bar_space = 42;
    var draw_w = width - bar_space;
    var ox = draw_w * 0.5 + rx * scale;
    var oy = height * 0.5 - fy * scale;

    return [ox, oy, fz];
}

function paint() {
    var w = width;
    var h = height;
    var bar_space = 42;

    with (mgraphics) {
        // Background
        set_source_rgba(bg_r, bg_g, bg_b, 1.0);
        rectangle(0, 0, w, h);
        fill();

        if (auto_rotate && !dragging) {
            rot_y += rot_speed;
        }

        // --- Attractor trail ---
        if (trail_count > 1) {
            set_line_width(1.0);

            for (var i = 1; i < trail_count; i++) {
                var idx_prev = (trail_idx - trail_count + i - 1 + trail_max) % trail_max;
                var idx_curr = (trail_idx - trail_count + i + trail_max) % trail_max;

                var p1 = project(trail_x[idx_prev], trail_y[idx_prev], trail_z[idx_prev]);
                var p2 = project(trail_x[idx_curr], trail_y[idx_curr], trail_z[idx_curr]);

                var age = i / trail_count;
                var alpha = age * age * 0.75;

                var r = trail_color[0] * (1 - age) + 0.9 * age;
                var g = trail_color[1] * (1 - age) + 0.7 * age;
                var b = trail_color[2] * (1 - age) + 1.0 * age;

                set_source_rgba(r, g, b, alpha);
                move_to(p1[0], p1[1]);
                line_to(p2[0], p2[1]);
                stroke();
            }
        }

        // --- Current position dot ---
        if (trail_count > 0) {
            var cp = project(cur_x, cur_y, cur_z);

            set_source_rgba(0.8, 0.6, 1.0, 0.25);
            arc(cp[0], cp[1], 6, 0, Math.PI * 2);
            fill();

            set_source_rgba(1.0, 1.0, 1.0, 1.0);
            arc(cp[0], cp[1], 2.5, 0, Math.PI * 2);
            fill();
        }

        // --- X Y Z bar meters (right edge) ---
        var bar_w = 7;
        var bar_h = h - 24;
        var bar_top = 14;
        var bar_gap = 12;
        var bar_x_start = w - bar_space + 6;

        var axes = [
            { label: "X", val: norm_x, color: x_color },
            { label: "Y", val: norm_y, color: y_color },
            { label: "Z", val: norm_z, color: z_color }
        ];

        for (var a = 0; a < 3; a++) {
            var bx = bar_x_start + a * bar_gap;
            var ax = axes[a];

            // Bar bg
            set_source_rgba(0.18, 0.18, 0.22, 0.8);
            rectangle(bx, bar_top, bar_w, bar_h);
            fill();

            // Bar fill
            var fill_h = ax.val * bar_h;
            set_source_rgba(ax.color[0], ax.color[1], ax.color[2], 0.85);
            rectangle(bx, bar_top + bar_h - fill_h, bar_w, fill_h);
            fill();

            // Border
            set_source_rgba(0.35, 0.35, 0.4, 0.5);
            set_line_width(0.5);
            rectangle(bx, bar_top, bar_w, bar_h);
            stroke();

            // Label
            set_source_rgba(ax.color[0], ax.color[1], ax.color[2], 0.9);
            select_font_face("Arial");
            set_font_size(8);
            move_to(bx, bar_top - 3);
            show_text(ax.label);
        }
    }
}

function onclick(mx, my, btn, cmd, shift) {
    dragging = 1;
    last_mx = mx;
    last_my = my;
}

function ondrag(mx, my, btn, cmd, shift) {
    if (dragging) {
        var dx = mx - last_mx;
        var dy = my - last_my;
        rot_y += dx * 0.01;
        rot_x += dy * 0.01;
        rot_x = Math.max(-1.5, Math.min(1.5, rot_x));
        last_mx = mx;
        last_my = my;
        mgraphics.redraw();
    }
}

function onresize(w, h) {
    width = w;
    height = h;
    mgraphics.redraw();
}

function onidle(mx, my, btn) {
    if (!btn) dragging = 0;
}

function reset_view() {
    rot_y = 0.4;
    rot_x = 0.3;
    mgraphics.redraw();
}

function clear() {
    trail_count = 0;
    trail_idx = 0;
    mgraphics.redraw();
}

loadbang.immediate = 1;
