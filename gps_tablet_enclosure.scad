// ============================================================================
// Parametric Car Dashboard GPS Navigation Tablet Enclosure (Easy-to-Print)
// Hardware: 2.8" SPI TFT Display Monitor + Aux Sensors (External Main Board)
// Units: millimeters (mm)
//
// PRINTABILITY DESIGN:
//   - Uses ONLY M2.5x6 self-tapping screws throughout (no nuts or inserts needed!)
//   - Every part prints flat on the build plate with ZERO supports required!
//   - Rugged dual-screw clevis tilt hinge (teardrop bores = zero overhangs) + slotted base.
//   - Optional sun-visor hood prints separately and slides onto the front bezel.
//
// TIP FOR CAR DASHBOARD USE:
//   Print in PETG, ASA, or ABS (PLA can warp in a hot parked car).
// ============================================================================

/* [Render Mode] */
// Select which part to render or export:
//   "assembly"   - Complete upright front-facing assembly on dashboard mount
//   "exploded"   - Upright front-facing exploded view
//   "front"      - Printable front bezel (face-down on bed, NO supports)
//   "back"       - Printable rear shell (rear-down on bed, NO supports)
//   "visor"      - Printable clip-on sun visor hood (NO supports)
//   "mount"      - Printable 2-piece clevis tilt mount side-by-side (NO supports)
//   "mount_base" - Dashboard clevis fork base only
//   "mount_tab"  - Tablet rear clevis tongue adapter only
part = "exploded"; // [assembly, exploded, front, back, visor, mount, mount_base, mount_tab]

// Show ghosted hardware mockups & visor in assembly/exploded modes
show_hardware   = true;
enable_visor    = true;

/* [Resolution] */
$fn = 48;

/* [Enclosure Dimensions & Wall Thickness] */
wall         = 2.6;   // Outer wall thickness
face_thick   = 2.4;   // Front bezel thickness over TFT PCB (safe depth for M2.5x6)
corner_r     = 7.0;   // Tablet outer corner radius
visor_depth  = 9.0;   // Sun-visor hood projection (anti-glare)
visor_thick  = 2.2;   // Visor wall thickness
clearance    = 0.35;  // Fit clearance around PCBs

/* [2.8" TFT Display Parameters (Typical ILI9341 2.8" SPI Module)] */
// Measure your exact TFT PCB with calipers and update these values!
tft_pcb_w       = 86.0;  // PCB width in landscape orientation
tft_pcb_h       = 50.0;  // PCB height in landscape orientation
tft_pcb_t       = 1.6;   // PCB thickness
tft_screen_t    = 3.4;   // Glass/metal LCD stack height above PCB
tft_win_w       = 60.0;  // Visible active screen width
tft_win_h       = 45.0;  // Visible active screen height
tft_win_off_x   = 2.0;   // Active area X offset from PCB center (away from pins)
tft_win_off_y   = 0.0;   // Active area Y offset from PCB center
tft_hole_dx     = 80.0;  // Mounting hole spacing X
tft_hole_dy     = 44.0;  // Mounting hole spacing Y

/* [Bottom Umbilical Cable Exit (TFT + Auxiliary Sensors)] */
cable_exit_w    = 9.0;   // Cable bundle slot width on bottom edge
cable_exit_h    = 6.0;   // Cable bundle slot height on bottom edge
cable_exit_x    = -24.0; // X offset on bottom edge (clears center hinge, near TFT pins)

/* [Fasteners (All M2.5x6 Self-Tapping Screws)] */
screw_d         = 2.7;   // M2.5 clearance hole
screw_selftap_d = 2.15;  // M2.5 self-tap pilot bore in PETG/ABS/PLA
screw_head_d    = 5.0;   // M2.5 pan/socket head diameter
driver_bore_d   = 7.0;   // Counterbore pocket width (head + screwdriver clearance)
boss_od         = 10.0;  // Corner screw boss outer diameter

/* [Clevis Tilt Mount (M2.5x6 Dual-Pin, Easy-to-Print)] */
ear_w           = 16.0;  // Clevis ear width (Y)
tongue_t        = 10.0;  // Center tongue thickness (X) for opposing M2.5x6 screws
fork_gap        = 10.4;  // Gap between fork ears (0.2mm clearance per side)
fork_ear_t      = 4.6;   // Each fork ear thickness (2.0mm flange + 2.6mm counterbore)
dash_pivot_z    = 56.0;  // Pivot height above dashboard (bottom cable clearance)
mount_dx        = 24.0;  // Spacing between the 2x M2.5x6 adapter screws on back shell
mount_y         = -6.0;  // Mount center Y offset in tablet coordinates
assembly_tilt   = 0.0;   // Preview tilt in degrees (e.g. -12 tilts screen up)

// ============================================================================
// Derived Dimensions
// ============================================================================
side_margin     = 15.0;  // Generous room for TFT wiring, future sensors & corner bosses
bottom_margin   = 9.0;
top_margin      = 9.0;

body_w = tft_pcb_w + 2 * side_margin;
body_h = tft_pcb_h + top_margin + bottom_margin;

tft_center_y = (bottom_margin - top_margin) / 2;

front_depth = face_thick + tft_screen_t + 3.0;
back_depth  = 12.0;      // Roomy rear cavity for TFT wiring & auxiliary sensors
total_depth = front_depth + back_depth;

// Corner M2.5 screw boss coordinates
boss_x = body_w / 2 - wall - boss_od / 2 - 0.5;
boss_y = body_h / 2 - wall - boss_od / 2 - 0.5;

// Distance from rear shell outer surface to M5 hinge pivot center
tab_plate_t     = 4.0;
tab_pivot_off   = 12.0;
pivot_from_back = tab_plate_t + tab_pivot_off; // 16.0mm behind rear shell
pivot_local_z   = total_depth + pivot_from_back;

// Upright & front-facing wrapper (-Y = front screen, +Z = top)
// Note: local +X becomes world -X after rotate([90,0,180]), pivoting on the M5 bolt.
module upright_front_facing(y_offset = 0) {
    translate([0, y_offset + pivot_local_z, dash_pivot_z])
        rotate([assembly_tilt, 0, 0])
            translate([0, -pivot_local_z, -mount_y])
                rotate([90, 0, 180])
                    children();
}

// ============================================================================
// Main Dispatcher
// ============================================================================
if (part == "assembly") {
    upright_front_facing(0) {
        front_bezel();
        if (enable_visor)
            translate([0, 0, -visor_depth])
                visor_hood();
        translate([0, 0, front_depth])
            back_shell();
        translate([0, mount_y, total_depth])
            hinge_tab();
        if (show_hardware)
            hardware_mockups();
    }
    translate([0, pivot_local_z, 0])
        dash_base();
} else if (part == "exploded") {
    if (enable_visor)
        upright_front_facing(-58)
            visor_hood();
    upright_front_facing(-34)
        front_bezel();
    if (show_hardware)
        upright_front_facing(-12)
            hardware_mockups();
    upright_front_facing(14)
        translate([0, 0, front_depth])
            back_shell();
    upright_front_facing(36)
        translate([0, mount_y, total_depth])
            hinge_tab();
    translate([0, pivot_local_z + 58, 0])
        dash_base();
} else if (part == "front") {
    // Prints flat face-down on build plate (Z = 0) with ZERO supports
    front_bezel();
} else if (part == "back") {
    // Prints flat rear-face-down on build plate (Z = 0) with ZERO supports
    translate([0, 0, back_depth])
        rotate([180, 0, 0])
            back_shell();
} else if (part == "visor") {
    // Prints flat on front rim (Z = 0) with ZERO supports
    visor_hood();
} else if (part == "mount") {
    // Both mount parts laid flat side-by-side for single-plate printing
    translate([-34, 0, 0])
        dash_base();
    translate([24, 0, 0])
        hinge_tab();
} else if (part == "mount_base") {
    dash_base();
} else if (part == "mount_tab") {
    hinge_tab();
}

// ============================================================================
// 2D & 3D Helper Modules
// ============================================================================
module rounded_rect_2d(w, h, r) {
    offset(r = r)
        offset(delta = -r)
            square([w, h], center = true);
}

module rounded_box(w, h, d, r, top_chamfer = 0) {
    if (top_chamfer > 0) {
        hull() {
            linear_extrude(height = 0.01)
                rounded_rect_2d(w - 2 * top_chamfer, h - 2 * top_chamfer, max(1, r - top_chamfer));
            translate([0, 0, top_chamfer])
                linear_extrude(height = d - top_chamfer)
                    rounded_rect_2d(w, h, r);
        }
    } else {
        linear_extrude(height = d)
            rounded_rect_2d(w, h, r);
    }
}

// Horizontal teardrop hole along X (45-deg roof, prints with zero overhangs)
module teardrop_x(d, len) {
    r = d / 2;
    rotate([0, 90, 0])
        linear_extrude(height = len, center = true)
            hull() {
                circle(r = r);
                polygon([[0, r * 0.707], [0, -r * 0.707], [-r * 1.414, 0]]);
            }
}

// ============================================================================
// Part 1: Front Bezel (Flat Face-Down Print, Zero Supports)
// ============================================================================
module front_bezel() {
    color("#2c313a")
    difference() {
        rounded_box(body_w, body_h, front_depth, corner_r, top_chamfer = 1.6);

        // Hollow interior cavity
        translate([0, 0, face_thick])
            linear_extrude(height = front_depth)
                rounded_rect_2d(body_w - 2 * wall, body_h - 2 * wall, max(1, corner_r - wall));

        // Display viewing window with subtle inner bevel
        translate([tft_win_off_x, tft_center_y + tft_win_off_y, -0.5]) {
            linear_extrude(height = face_thick + 1.5)
                rounded_rect_2d(tft_win_w, tft_win_h, 1.5);
            hull() {
                linear_extrude(height = 0.01)
                    rounded_rect_2d(tft_win_w + 2.4, tft_win_h + 2.4, 2.2);
                translate([0, 0, face_thick * 0.7])
                    linear_extrude(height = 0.01)
                        rounded_rect_2d(tft_win_w, tft_win_h, 1.5);
            }
        }

        // Alignment rabbet around split seam
        translate([0, 0, front_depth - 1.5])
            linear_extrude(height = 2.0)
                difference() {
                    rounded_rect_2d(body_w - wall, body_h - wall, max(1, corner_r - wall / 2));
                    rounded_rect_2d(body_w - 2 * wall - 0.5, body_h - 2 * wall - 0.5, max(1, corner_r - wall));
                }

        // Bottom-edge umbilical cable exit half-notch (matches back shell)
        translate([cable_exit_x, -body_h / 2, front_depth])
            cube([cable_exit_w, wall * 3, cable_exit_h], center = true);
    }

    // Internal TFT PCB standoffs (4x, M2.5x6 self-tap: 1.6mm PCB + 4.4mm bore bite)
    for (sx = [-1, 1], sy = [-1, 1]) {
        translate([sx * tft_hole_dx / 2, tft_center_y + sy * tft_hole_dy / 2, 1.2])
            difference() {
                cylinder(d = 6.2, h = face_thick + tft_screen_t - 1.2);
                translate([0, 0, face_thick + tft_screen_t - 1.2 - 4.6])
                    cylinder(d = screw_selftap_d, h = 4.8);
            }
    }

    // 4x Corner M2.5x6 self-tap screw bosses (3.8mm engagement)
    for (sx = [-1, 1], sy = [-1, 1]) {
        translate([sx * boss_x, sy * boss_y, face_thick])
            difference() {
                cylinder(d = boss_od, h = front_depth - face_thick - 0.1);
                translate([0, 0, front_depth - face_thick - 4.8])
                    cylinder(d = screw_selftap_d, h = 5.0);
            }
    }
}

// ============================================================================
// Part 1b: Optional Slide-On Sun-Visor Hood (Zero Supports)
// ============================================================================
module visor_hood() {
    fit_w = body_w + 2 * visor_thick + 0.4;
    fit_h = body_h + 2 * visor_thick + 0.4;
    fit_r = corner_r + visor_thick;
    sleeve_d = 6.0; // Slides onto front perimeter of bezel

    color("#23272e")
    difference() {
        linear_extrude(height = visor_depth + sleeve_d)
            difference() {
                rounded_rect_2d(fit_w, fit_h, fit_r);
                rounded_rect_2d(body_w + 0.3, body_h + 0.3, corner_r);
            }
        // Cut away lower half so touch/screen access stays open
        translate([0, -fit_h * 0.36, (visor_depth + sleeve_d) / 2])
            cube([fit_w + 4, fit_h * 0.88, visor_depth + sleeve_d + 2], center = true);
    }
}

// ============================================================================
// Part 2: Back Shell (Flat Rear-Down Print, Zero Supports)
// ============================================================================
module back_shell() {
    color("#383e4a")
    difference() {
        union() {
            // Main rear body with chamfered back edge
            translate([0, 0, back_depth])
                mirror([0, 0, 1])
                    rounded_box(body_w, body_h, back_depth, corner_r, top_chamfer = 2.2);

            // Alignment tongue that seats into front_bezel
            translate([0, 0, -1.3])
                linear_extrude(height = 1.4)
                    difference() {
                        rounded_rect_2d(body_w - wall - 0.4, body_h - wall - 0.4, max(1, corner_r - wall / 2));
                        rounded_rect_2d(body_w - 2 * wall + 0.4, body_h - 2 * wall + 0.4, max(1, corner_r - wall));
                    }
        }

        // Hollow interior cavity
        difference() {
            linear_extrude(height = back_depth - wall)
                rounded_rect_2d(body_w - 2 * wall, body_h - 2 * wall, max(1, corner_r - wall));

            // 4x Corner screw pillars solid from split seam to rear wall
            for (sx = [-1, 1], sy = [-1, 1]) {
                translate([sx * boss_x, sy * boss_y, -0.1])
                    cylinder(d = boss_od, h = back_depth - wall + 0.2);
            }

            // 2x Internal M2.5x6 self-tap bosses for rear mount adapter (4.8mm total depth)
            for (sx = [-1, 1]) {
                translate([sx * mount_dx / 2, mount_y, back_depth - wall - 2.2])
                    cylinder(d = 8.0, h = 2.4);
            }
        }

        // 4x Corner M2.5x6 clearance holes + deep counterbore pockets (2.2mm flange)
        // Note: 0.25mm sacrificial bridge layer at Z=1.95..2.20 prints support-free; poke through with screw
        for (sx = [-1, 1], sy = [-1, 1]) {
            translate([sx * boss_x, sy * boss_y, -0.5])
                cylinder(d = screw_d, h = 2.45);
            translate([sx * boss_x, sy * boss_y, 2.2])
                cylinder(d = driver_bore_d, h = back_depth);
        }

        // 2x Rear mount M2.5x6 self-tap pilot bores (4.3mm deep blind bores from rear wall)
        for (sx = [-1, 1]) {
            translate([sx * mount_dx / 2, mount_y, back_depth - 4.3])
                cylinder(d = screw_selftap_d, h = 4.8);
        }

        // Bottom-edge umbilical cable exit half-notch (matches front bezel)
        translate([cable_exit_x, -body_h / 2, 0])
            cube([cable_exit_w, wall * 3, cable_exit_h], center = true);

        // Passive dashboard cooling vent slots
        for (i = [-2 : 2]) {
            translate([-body_w / 2 + 26 + i * 4.5, body_h / 2 - 12, back_depth - wall - 0.5])
                hull() {
                    translate([0, -4, 0]) cylinder(d = 2.0, h = wall + 1.5);
                    translate([0,  4, 0]) cylinder(d = 2.0, h = wall + 1.5);
                }
            translate([body_w / 2 - 26 + i * 4.5, -body_h / 2 + 12, back_depth - wall - 0.5])
                hull() {
                    translate([0, -4, 0]) cylinder(d = 2.0, h = wall + 1.5);
                    translate([0,  4, 0]) cylinder(d = 2.0, h = wall + 1.5);
                }
        }
    }
}

// ============================================================================
// Part 3a: Tablet Rear Clevis Tongue Adapter (Flat Print, Zero Supports)
// Bolts to back_shell via 2x M2.5x6 screws (2.0mm flange -> 4.0mm thread bite)
// ============================================================================
module hinge_tab() {
    plate_w = mount_dx + 16.0;
    plate_h = 20.0;

    color("#2c313a")
    difference() {
        union() {
            // Flat bolt-on mounting plate
            linear_extrude(height = tab_plate_t)
                rounded_rect_2d(plate_w, plate_h, 4.0);

            // Gusseted clevis tongue ear with rounded pivot tip
            hull() {
                translate([0, 0, tab_plate_t])
                    cube([tongue_t, ear_w + 4.0, 0.2], center = true);
                translate([0, 0, pivot_from_back])
                    rotate([0, 90, 0])
                        cylinder(d = ear_w, h = tongue_t, center = true);
            }
            // Side stiffening ribs at ear root (45-deg overhang-free, clears M2.5 pockets)
            hull() {
                translate([0, 0, tab_plate_t])
                    cube([tongue_t + 4.0, ear_w - 2.0, 0.2], center = true);
                translate([0, 0, tab_plate_t + 3.5])
                    cube([tongue_t, ear_w - 2.0, 0.2], center = true);
            }
        }

        // Opposing teardrop M2.5x6 self-tap bores (4.2mm deep each side, 1.6mm solid core)
        for (sx = [-1, 1]) {
            translate([sx * (tongue_t / 2 - 2.0), 0, pivot_from_back])
                teardrop_x(screw_selftap_d, 4.4);
        }

        // 2x M2.5x6 mounting holes + counterbore pockets (2.0mm flange thickness)
        for (sx = [-1, 1]) {
            translate([sx * mount_dx / 2, 0, -0.5])
                cylinder(d = screw_d, h = tab_plate_t + 1.0);
            translate([sx * mount_dx / 2, 0, 2.0])
                cylinder(d = driver_bore_d, h = tab_plate_t);
        }
    }
}

// ============================================================================
// Part 3b: Car Dashboard Clevis Fork Base (Flat Print, Zero Supports)
// Clamps hinge_tab with 2x opposing M2.5x6 screws (one from each fork ear)
// ============================================================================
module dash_base() {
    base_w = 56.0;
    base_d = 48.0;
    base_t = 4.2;
    ear_x  = fork_gap / 2 + fork_ear_t / 2;
    flange_t = 2.0; // Leaves 4.0mm of M2.5x6 to cross 0.2mm gap + 3.8mm into tongue

    color("#20242b")
    difference() {
        union() {
            // Wide flat base plate (3M VHB tape or M4 screw slots)
            linear_extrude(height = base_t)
                rounded_rect_2d(base_w, base_d, 8.0);

            // Twin clevis fork ears with wide tapered root for stiffness
            for (sx = [-1, 1]) {
                hull() {
                    translate([sx * ear_x, 0, base_t - 0.2])
                        cube([fork_ear_t + 4.0, 30.0, 0.4], center = true);
                    translate([sx * ear_x, 0, dash_pivot_z])
                        rotate([0, 90, 0])
                            cylinder(d = ear_w, h = fork_ear_t, center = true);
                }
            }
        }

        // Teardrop M2.5 clearance holes + counterbore pockets in both fork ears
        for (sx = [-1, 1]) {
            translate([sx * ear_x, 0, dash_pivot_z])
                teardrop_x(screw_d, fork_ear_t + 2.0);
            translate([sx * (fork_gap / 2 + flange_t + 2.0), 0, dash_pivot_z])
                teardrop_x(driver_bore_d, 4.0);
        }

        // 2x Slotted M4 screw holes on dashboard base (allows slight yaw adjustment)
        for (sx = [-1, 1]) {
            hull() {
                for (dy = [-4, 4]) {
                    translate([sx * 20, dy, -0.5])
                        cylinder(d = 4.4, h = base_t + 1.0);
                }
            }
            hull() {
                for (dy = [-4, 4]) {
                    translate([sx * 20, dy, 2.2])
                        cylinder(d = 8.4, h = base_t);
                }
            }
        }
    }
}

// ============================================================================
// Hardware Mockups (Reference Only - Disabled for Printing)
// ============================================================================
module hardware_mockups() {
    // 1. 2.8" TFT Display Module
    translate([0, tft_center_y, face_thick]) {
        color("#111418", 0.9)
            translate([tft_win_off_x, tft_win_off_y, tft_screen_t / 2])
                cube([tft_win_w + 4, tft_win_h + 3, tft_screen_t], center = true);
        color("#b82525", 0.85)
            translate([0, 0, tft_screen_t + tft_pcb_t / 2])
                cube([tft_pcb_w, tft_pcb_h, tft_pcb_t], center = true);
    }
}
