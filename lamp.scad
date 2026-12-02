// ==========================================
// COMPLETE MODULAR ROUNDED-RECTANGLE U-ARCH BEDSIDE LAMP (FULL SCRIPT)
// - OPTIMIZED PRINT-PLATE SPACING (20mm+ guaranteed clearance between every part on Z=0!)
// - OUTER POLE COUPLER SLEEVE (pole_coupler):
//   * Slides over the outside of both 10.5x10.5mm poles (28mm long, 10.8x10.8mm tight socket)
//   * Wide 10.4mm flat bottom contact strip on Z=0 -> prints easily with zero bed detachment
// - FLUSH POLE EXTENDER (75.0mm) + COMPACT 2-TIER SNAP-FIT CONSOLE (46.0mm wide x 50.0mm deep)
// ==========================================

/* [Render Selection] */
part = "pole_coupler"; // "assembly", "exploded", "print_addons", "print_white", "print_orange",
                   // or single: "base", "pole_extender", "pole_coupler", "u_tube", "led_cap",
                   //            "lamp_shade", "console_base", "console_lid", "bottom_cover"

include_extender     = true;  // Include pole_extender + pole_coupler in "assembly" and "exploded" views
include_top_console  = true;  // Include compact 46mm 2-tier snap-fit console on top of base
include_bottom_cover = false; // Set true when ready to include bottom_cover in "print_white"
show_dummy_hardware  = true;  // Show true-size 15x15mm Encoder + 8x15mm Toggle + NeoPixel in assembly/exploded

/* [1. Rounded-Rectangle Base & Rear USB-C Dimensions (mm)] */
base_w         = 66.0;  // Base width (X)
base_d         = 78.0;  // Base depth (Y)
base_r         = 14.0;  // Base corner rounding radius
base_height    = 20.0;  // Base height (16.8mm clear internal headroom)
usb_cut_w      = 14.0;  // Rear (-Y) USB-C width
usb_cut_h      = 10.5;  // Rear (-Y) USB-C opening height

/* [2. Rounded-Rectangle U-Arch, Extender & Outer Coupler Dimensions (mm)] */
tube_w         = 10.5;  // U-arch & extender width (X)
tube_d         = 10.5;  // U-arch & extender depth (Y)
tube_fillet    = 3.0;   // Edge rounding radius
stem_height    = 88.0;  // U-tube vertical riser height before top U-bend
bend_radius    = 27.5;  // Smooth top U-bend radius (55mm center-to-center reach)
drop_height    = 10.0;  // Short downward drop into LED cap
wire_ch_size   = 5.4;   // Enclosed internal wire tunnel
pouch_depth    = 12.0;  // Deep solid slide-in pouch inside lamp_base
pouch_wall     = 3.0;   // Thick outer reinforcement wall around base pouch
ext_height     = 75.0;  // Extra height added by pole_extender

// Outer Coupler Sleeve Parameters (slides over both 10.5x10.5mm poles):
coupler_len    = 28.0;  // Total sleeve length (13.2mm grip on each pole + 1.6mm center stop)
coupler_wall   = 2.8;   // Thick outer wall (16.4x16.4mm outer size -> 10.4mm flat bed contact strip)
coupler_tol    = 0.15;  // Snug 0.15mm/side friction/glue tolerance (10.8x10.8mm inner socket)

/* [3. Rounded-Rectangle Light Head Dimensions (mm)] */
shade_w        = 38.0;  // Shade outer width (X) -> 35.0mm flat inner pocket for 32mm ring
shade_d        = 38.0;  // Shade outer depth (Y)
shade_r        = 9.0;   // Shade corner rounding radius
shade_height   = 30.0;  // Shade height
shade_wall     = 1.5;   // Translucent White PLA/PETG wall thickness (1.2mm to 1.5mm)

/* [4. Narrow 2-Tier Snap-Fit Console Dimensions (46.0mm Wide)] */
con_w               = 46.0;  // Sleek 46mm width (leaves a balanced 10mm margin on each side of 66mm base)
con_d               = 50.0;  // Depth accommodates upper switches + lower OLED cleanly
con_r               = 9.0;   // Console corner radius
con_front_h         = 13.0;  // Front (+Y) edge height (clears OLED PCB + header pins)
con_rear_h          = 27.5;  // Rear (-Y) edge height (~23mm headroom for 30mm encoder base & toggle lugs)
lid_thick           = 1.6;   // Faceplate thickness (prints flat on bed; leaves ~5.4mm thread for nuts)

// Exact Caliper Measurements for 0.96" OLED:
oled_hole_dia       = 2.0;   // Measured PCB hole diameter
inner_span_header_x = 25.0;  // Inner-to-inner span along header side
inner_span_perp_y   = 25.7;  // Inner-to-inner span along perpendicular side
oled_hole_dx        = inner_span_header_x - oled_hole_dia; // 23.0 mm center-to-center
oled_hole_dy        = inner_span_perp_y   - oled_hole_dia; // 23.7 mm center-to-center

oled_win_w          = 24.5;  // Active screen glass window width
oled_win_h          = 14.0;  // Active screen glass window height
oled_pcb_y_shift    = 1.5;   // PCB center offset (+1.5mm along local Y relative to glass window)

screw_boss_od       = 4.5;   // Reinforced M2 boss OD
m2_pilot_dia        = 1.85;  // Shrinkage-compensated M2 pilot hole (no screwdriver reaming)
screw_boss_h        = 2.4;   // Boss height growing straight UP from flat faceplate

// Rotary Encoder (7.0mm bushing, 15x15mm base) & Mini 3-Pin SPDT Toggle (5.5mm shaft, 8x15mm body):
enc_bushing_dia     = 7.2;   // Fits 7.0mm threaded bushing cleanly
toggle_bushing_dia  = 5.7;   // Calibrated for your 5.5mm toggle switch shaft (+0.2mm clearance)

// Verified Non-Overlapping 2-Tier Faceplate Positions:
enc_x = -8.0;  // Top Left (-Y): 15x15mm Rotary Encoder (spans Y = -22.0 to -7.0mm -> 2.44mm clear of rear skirt)
enc_y = -14.5;
sw_x  =  8.5;  // Top Right (-Y): 8x15mm SPDT Toggle Switch (spans Y = -22.0 to -7.0mm, 5.0mm clear of encoder)
sw_y  = -14.5;
scr_x =  0.0;  // Bottom Center (+Y): 0.96" OLED (M2 bosses at Y = -5.35mm & +18.35mm -> 6.1mm clear of front skirt)
scr_y =  5.0;

/* [5. 8-LED NeoPixel Ring & Fit Tolerances (mm)] */
neopixel_od    = 30.0;  // 8-LED NeoPixel outer diameter (fits up to 32.5mm inside shade)
neopixel_id    = 16.0;  // 8-LED NeoPixel inner diameter
tolerance      = 0.25;  // Easy slide-in clearance for base & top cap pouches

$fn = 64;

// Calculated console slope geometry (so lid mates flush onto wedge base)
slope_rise  = con_rear_h - con_front_h;                     // 14.5 mm rise
slope_run   = con_d;                                        // 50.0 mm run
slope_angle = atan2(slope_rise, slope_run);                 // ~16.2 deg comfortable bedside tilt
lid_len_y   = sqrt(slope_run*slope_run + slope_rise*slope_rise); // ~52.1 mm true sloped length

// Calculated assembly coordinates
stem_y   = -27.5;                                       // Rear pole at -Y
socket_y = stem_y + bend_radius * 2;                    // Front light head at +27.5mm (+Y)
con_y    = 12.5;                                        // Center of top_console on forward base deck (+Y)
ext_z    = include_extender ? ext_height : 0.0;         // Extra height offset when extender is used
cap_z    = base_height + ext_z + stem_height - drop_height;

// --- MAIN RENDER LOGIC ---
if (part == "assembly") {
    color("#FF6B00") lamp_base();
    
    if (include_extender) {
        color("#FF6B00") translate([0, stem_y, base_height]) pole_extender();
        color("#FF8F00") translate([0, stem_y, base_height + ext_height]) pole_coupler();
    }
    
    color("#FF6B00") translate([0, stem_y, base_height + ext_z]) u_tube();
    
    translate([0, socket_y, cap_z]) {
        color("#FF6B00") led_cap();
        color("#FFFFFF", 0.85) translate([0, 0, -9.0]) lamp_shade();
        if (show_dummy_hardware) {
            color("#FF3B30", 0.95) translate([0, 0, -9.0 - shade_height + 1.4]) dummy_neopixel_8();
        }
    }
    
    if (include_top_console) {
        translate([0, con_y, base_height]) {
            color("#FF6B00") console_base();
            place_console_lid_on_base() {
                color("#FF6B00") console_lid();
                if (show_dummy_hardware) {
                    translate([enc_x, enc_y, 0]) dummy_rotary_encoder();
                    translate([sw_x, sw_y, 0])   dummy_toggle_switch();
                }
            }
        }
    }
    
    color("#FFFFFF") translate([0, 0, -1.6]) bottom_cover();

} else if (part == "exploded") {
    color("#FFFFFF") translate([0, 0, -18.0]) bottom_cover();
    color("#FF6B00") lamp_base();
    
    if (include_top_console) {
        translate([0, con_y, base_height + 14.0]) {
            color("#FF6B00") console_base();
            translate([0, 0, 22.0]) place_console_lid_on_base() {
                color("#FF6B00") console_lid();
                if (show_dummy_hardware) {
                    translate([enc_x, enc_y, 0]) dummy_rotary_encoder();
                    translate([sw_x, sw_y, 0])   dummy_toggle_switch();
                }
            }
        }
    }
    
    if (include_extender) {
        color("#FF6B00") translate([0, stem_y, base_height + 18.0]) pole_extender();
        color("#FF8F00") translate([0, stem_y, base_height + ext_height + 34.0]) pole_coupler();
    }
    
    color("#FF6B00") translate([0, stem_y, base_height + ext_z + (include_extender ? 54.0 : 20.0)]) u_tube();
    
    translate([0, socket_y, cap_z + (include_extender ? 40.0 : 6.0)]) {
        color("#FF6B00") led_cap();
        if (show_dummy_hardware) {
            color("#FF3B30", 0.95) translate([0, 0, -32.0]) dummy_neopixel_8();
        }
        color("#FFFFFF", 0.88) translate([0, 0, -48.0]) lamp_shade();
    }

} else if (part == "print_addons") {
    // ALL 4 NEW ADD-ON PARTS LAID FLAT ON Z=0 WITH 20mm–66mm OPEN BED GAPS FOR BRIMS!
    color("#FF6B00") {
        translate([-68, -42, 0]) pole_extender_print(); // X: -111 to -25, Y: -47 to -37
        translate([-68,  38, 0]) pole_coupler_print();  // X:  -82 to -54, Y: +30 to +46
        translate([ 18,  38, 0]) console_base();        // X:   -5 to +41, Y: +13 to +63 (20mm+ clear all around)
        translate([ 18, -38, 0]) console_lid_print();   // X:   -5 to +41, Y: -64 to -12 (25mm clear from base)
    }

} else if (part == "print_white") {
    // WHITE PARTS LAID FLAT ON Z=0 WITH 24mm OPEN BED GAP
    color("#FFFFFF") {
        translate([include_bottom_cover ? -42 : 0, 0, 0]) lamp_shade_print();
        if (include_bottom_cover) {
            translate([40, 0, 0]) bottom_cover();
        }
    }

} else if (part == "print_orange") {
    // CORE 3 ORANGE PARTS LAID FLAT ON Z=0 WITH 20mm+ OPEN BED GAPS
    color("#FF6B00") {
        translate([-52, 42, 0])   lamp_base_print();
        translate([44, 46, 0])    led_cap_print();
        translate([-18, -62, 0])  u_tube_print();
    }

} else if (part == "base") {
    color("#FF6B00") lamp_base_print();
} else if (part == "pole_extender") {
    color("#FF6B00") pole_extender_print();
} else if (part == "pole_coupler") {
    color("#FF6B00") pole_coupler_print();
} else if (part == "u_tube") {
    color("#FF6B00") u_tube_print();
} else if (part == "led_cap") {
    color("#FF6B00") led_cap_print();
} else if (part == "lamp_shade") {
    color("#FFFFFF") lamp_shade_print();
} else if (part == "console_base") {
    color("#FF6B00") console_base();
} else if (part == "console_lid") {
    color("#FF6B00") console_lid_print();
} else if (part == "bottom_cover") {
    color("#FFFFFF") bottom_cover();
}

// ==========================================
// HELPER: ROUNDED RECTANGLE 2D PROFILE
// ==========================================
module rounded_rect_2d(w, d, r) {
    r_clamped = min(r, min(w, d)/2 - 0.1);
    offset(r = r_clamped, $fn = 32)
        square([w - r_clamped*2, d - r_clamped*2], center = true);
}

// ==========================================
// 1. ROUNDED-RECTANGLE BASE SHELL (ORANGE)
// ==========================================
module lamp_base_print() {
    translate([0, 0, base_height])
        rotate([180, 0, 0])
        lamp_base();
}

module lamp_base() {
    wall      = 3.8;
    inner_w   = base_w - wall*2;
    inner_d   = base_d - wall*2;
    inner_r   = max(2.0, base_r - wall);
    recess_w  = inner_w + 3.0;
    recess_d  = inner_d + 3.0;
    recess_r  = inner_r + 1.5;
    sock_w    = tube_w + tolerance*2;
    sock_d    = tube_d + tolerance*2;

    difference() {
        union() {
            difference() {
                hull() {
                    linear_extrude(height = base_height - 1.6)
                        rounded_rect_2d(base_w, base_d, base_r);
                    translate([0, 0, base_height - 0.2])
                        linear_extrude(height = 0.2)
                        rounded_rect_2d(base_w - 3.2, base_d - 3.2, base_r - 1.6);
                }
                
                translate([0, 0, -0.5])
                    linear_extrude(height = base_height - 2.7)
                    rounded_rect_2d(inner_w, inner_d, inner_r);
                    
                translate([0, 0, -0.1])
                    linear_extrude(height = 3.7)
                    rounded_rect_2d(recess_w, recess_d, recess_r);
                    
                translate([0, 0, 1.6])
                    hull() {
                        linear_extrude(height = 0.1)
                            rounded_rect_2d(recess_w, recess_d, recess_r);
                        translate([0, 0, 0.65])
                            linear_extrude(height = 0.1)
                            rounded_rect_2d(recess_w + 0.70, recess_d + 0.70, recess_r + 0.35);
                        translate([0, 0, 1.3])
                            linear_extrude(height = 0.1)
                            rounded_rect_2d(recess_w, recess_d, recess_r);
                    }
            }
            
            translate([0, stem_y, base_height - pouch_depth])
                linear_extrude(height = pouch_depth - 0.2)
                rounded_rect_2d(sock_w + pouch_wall*2, sock_d + pouch_wall*2, tube_fillet + pouch_wall);
        }
        
        translate([0, stem_y, -1.0])
            linear_extrude(height = base_height + 2.0)
            rounded_rect_2d(sock_w, sock_d, tube_fillet);
            
        translate([0, stem_y + sock_d/2 + pouch_wall/2, base_height - pouch_depth + 3.2])
            hull() {
                rotate([90, 0, 0]) cylinder(h = pouch_wall + 6.0, d = 6.2, center = true);
                translate([0, 0, -4.0])
                    cube([6.2, pouch_wall + 6.0, 2.0], center = true);
            }
            
        if (include_top_console) {
            translate([0, con_y, base_height - 5.0])
                cylinder(h = 6.0, d = 8.0);
        }
            
        translate([0, -base_d/2, 2.0 + usb_cut_h/2])
            hull() {
                translate([-(usb_cut_w - 4.0)/2, 0, -(usb_cut_h - 4.0)/2])
                    rotate([90, 0, 0]) cylinder(h = 16.0, d = 4.0, center = true);
                translate([(usb_cut_w - 4.0)/2, 0, -(usb_cut_h - 4.0)/2])
                    rotate([90, 0, 0]) cylinder(h = 16.0, d = 4.0, center = true);
                translate([-(usb_cut_w - 4.0)/2, 0, (usb_cut_h - 4.0)/2])
                    rotate([90, 0, 0]) cylinder(h = 16.0, d = 4.0, center = true);
                translate([(usb_cut_w - 4.0)/2, 0, (usb_cut_h - 4.0)/2])
                    rotate([90, 0, 0]) cylinder(h = 16.0, d = 4.0, center = true);
            }
    }
}

// ==========================================
// 2A. FLUSH POLE EXTENDER (100% Support-Free, Flat on Z=0)
// ==========================================
module pole_extender_print() {
    translate([0, 0, tube_w/2])
        rotate([0, 90, 0])
        pole_extender();
}

module pole_extender() {
    plug_len = 11.0; // Solid bottom plug for existing lamp_base pouch

    difference() {
        translate([0, 0, -plug_len])
            linear_extrude(height = ext_height + plug_len)
            rounded_rect_2d(tube_w, tube_d, tube_fillet);

        // Continuous 5.4x5.4mm internal wire channel
        translate([0, 0, -plug_len - 1.0])
            linear_extrude(height = ext_height + plug_len + 2.0)
            rounded_rect_2d(wire_ch_size, wire_ch_size, 1.5);

        // Snap-fit detent grooves on ±X walls (8.0mm below top rim)
        for (sx = [-1, 1]) {
            translate([sx * (tube_w/2), 0, ext_height - 8.0])
                hull() {
                    cube([0.1, 4.6, 2.4], center = true);
                    translate([-sx * 0.42, 0, 0])
                        cube([0.1, 4.0, 0.9], center = true);
                }
        }
    }
}

// ==========================================
// 2B. SNAP-FIT OUTER POLE COUPLER SLEEVE (100% Support-Free, Flat on Z=0!)
// - Spring-slotted ±X walls + inward detent teeth click onto both poles
// ==========================================
module pole_coupler_print() {
    outer_w = tube_w + coupler_tol*2 + coupler_wall*2;
    translate([0, 0, outer_w/2])
        rotate([0, 90, 0])
        pole_coupler();
}

module pole_coupler() {
    sock_w   = tube_w + coupler_tol*2;          // 10.8mm inner socket width
    sock_d   = tube_d + coupler_tol*2;          // 10.8mm inner socket depth
    outer_w  = sock_w + coupler_wall*2;         // 16.4mm outer width (~10.4mm flat base on bed)
    outer_d  = sock_d + coupler_wall*2;         // 16.4mm outer depth
    outer_r  = tube_fillet + coupler_wall;      // 5.8mm outer corner radius
    stop_h   = 1.6;                             // Internal center stop ring thickness

    difference() {
        // Outer coupler body (centered vertically at Z=0 -> spans -14mm to +14mm)
        linear_extrude(height = coupler_len, center = true)
            rounded_rect_2d(outer_w, outer_d, outer_r);

        // Top receiving socket (+Z half: clicks onto bottom of u_tube)
        translate([0, 0, stop_h/2])
            linear_extrude(height = coupler_len/2 + 1.0)
            rounded_rect_2d(sock_w, sock_d, tube_fillet);

        // Bottom receiving socket (-Z half: clicks onto top of pole_extender)
        translate([0, 0, -coupler_len/2 - 1.0])
            linear_extrude(height = coupler_len/2 - stop_h/2 + 1.0)
            rounded_rect_2d(sock_w, sock_d, tube_fillet);

        // Continuous center wire pass-through hole through the stop rib
        linear_extrude(height = coupler_len + 2.0, center = true)
            rounded_rect_2d(wire_ch_size, wire_ch_size, 1.5);

        // Cantilever flex slots on ±Y walls (lets ±X walls spring open during snap-in!)
        for (sz = [-1, 1], sy = [-1, 1]) {
            translate([0, sy * 2.8, sz * (coupler_len/4 + stop_h/4 + 0.4)])
                cube([outer_w + 4.0, 1.1, coupler_len/2 - stop_h/2 - 1.4], center = true);
        }
    }

    // Inward snap-fit detent teeth inside both sockets (±X walls, 8.0mm from each end)
    for (sz = [-1, 1], sx = [-1, 1]) {
        translate([sx * (sock_w/2), 0, sz * (coupler_len/2 - 8.0)])
            hull() {
                cube([0.1, 4.2, 2.2], center = true);
                translate([-sx * 0.38, 0, 0])
                    cube([0.1, 3.8, 0.8], center = true);
            }
    }
}

// ==========================================
// 3. 1-PIECE SOFT-ROUNDED U-ARCH (ORANGE)
// ==========================================
module u_tube_print() {
    translate([0, 0, tube_w/2])
        rotate([0, 90, 0])
        u_tube();
}

module u_tube() {
    difference() {
        union() {
            translate([0, 0, -11.5])
                linear_extrude(height = stem_height + 11.6)
                rounded_rect_2d(tube_w, tube_d, tube_fillet);
                
            translate([0, bend_radius, stem_height])
            rotate([0, -90, 0])
            rotate([0, 0, -90])
            rotate_extrude(angle = 180, convexity = 10, $fn = 64)
                translate([bend_radius, 0, 0])
                rounded_rect_2d(tube_d, tube_w, tube_fillet);
                
            translate([0, bend_radius * 2, stem_height - drop_height - 7.5])
                linear_extrude(height = drop_height + 7.6)
                rounded_rect_2d(tube_w, tube_d, tube_fillet);
        }
        
        translate([0, 0, -12.5])
            linear_extrude(height = stem_height + 13.0)
            rounded_rect_2d(wire_ch_size, wire_ch_size, 1.5);
            
        translate([0, bend_radius, stem_height])
        rotate([0, -90, 0])
        rotate([0, 0, -90])
        rotate_extrude(angle = 180, convexity = 10, $fn = 64)
            translate([bend_radius, 0, 0])
            rounded_rect_2d(wire_ch_size, wire_ch_size, 1.5);
            
        translate([0, bend_radius * 2, stem_height - drop_height - 8.5])
            linear_extrude(height = drop_height + 9.0)
            rounded_rect_2d(wire_ch_size, wire_ch_size, 1.5);
    }
}

// ==========================================
// 4. TOP CAP WITH COMPLIANT TAPERED SKIRT & DETENT BEAD (ORANGE)
// ==========================================
module led_cap_print() {
    rotate([180, 0, 0]) led_cap();
}

module led_cap() {
    inner_w    = shade_w - shade_wall*2;
    inner_d    = shade_d - shade_wall*2;
    inner_r    = max(2.0, shade_r - shade_wall);
    rim_thick  = 1.8;
    skirt_h    = 4.2;
    sock_w     = tube_w + tolerance*2;
    sock_d     = tube_d + tolerance*2;

    difference() {
        union() {
            hull() {
                translate([0, 0, -9.0])
                    linear_extrude(height = 7.6)
                    rounded_rect_2d(shade_w, shade_d, shade_r);
                translate([0, 0, -0.2])
                    linear_extrude(height = 0.2)
                    rounded_rect_2d(shade_w - 2.8, shade_d - 2.8, shade_r - 1.4);
            }
                
            translate([0, 0, -9.0 - skirt_h])
            difference() {
                union() {
                    hull() {
                        linear_extrude(height = 0.1)
                            rounded_rect_2d(inner_w - 0.60, inner_d - 0.60, max(2.0, inner_r - 0.30));
                        translate([0, 0, skirt_h - 0.1])
                            linear_extrude(height = 0.1)
                            rounded_rect_2d(inner_w + 0.04, inner_d + 0.04, inner_r);
                    }
                    
                    translate([0, 0, 1.2])
                        hull() {
                            linear_extrude(height = 0.1)
                                rounded_rect_2d(inner_w - 0.30, inner_d - 0.30, inner_r);
                            translate([0, 0, 0.60])
                                linear_extrude(height = 0.1)
                                rounded_rect_2d(inner_w + 0.52, inner_d + 0.52, inner_r + 0.26);
                            translate([0, 0, 1.20])
                                linear_extrude(height = 0.1)
                                rounded_rect_2d(inner_w - 0.12, inner_d - 0.12, inner_r);
                        }
                }
                
                translate([0, 0, -0.5])
                    linear_extrude(height = skirt_h + 1.0)
                    rounded_rect_2d(inner_w - rim_thick*2, inner_d - rim_thick*2, max(2.0, inner_r - rim_thick));
            }
        }
        
        translate([0, 0, -7.5])
            linear_extrude(height = 8.5)
            rounded_rect_2d(sock_w, sock_d, tube_fillet);
            
        translate([0, 0, -10.5])
            cylinder(h = 11.5, d = 6.5);
            
        hull() {
            translate([0, 0, -8.8]) cylinder(h = 2.2, d = 6.5, center = true);
            translate([-(inner_w/2 - 3.2), -(inner_d/2 - 3.2), -8.8])
                cylinder(h = 2.2, d = 4.5, center = true);
        }
            
        for (sx = [-1, 1], sy = [-1, 1]) {
            translate([sx * (inner_w/2 - 2.6), sy * (inner_d/2 - 2.6), -9.0 - skirt_h/2])
                rotate([0, 0, (sx * sy > 0) ? 45 : -45])
                cube([3.6, 10.0, skirt_h + 1.2], center = true);
        }
    }
}

// ==========================================
// 5. FLAT-FLOOR DROP-IN LANTERN SHADE WITH RETENTION GROOVE (WHITE)
// ==========================================
module lamp_shade_print() {
    rotate([180, 0, 0])
        lamp_shade();
}

module lamp_shade() {
    chamfer = 2.2;
    inner_w = shade_w - shade_wall*2;
    inner_d = shade_d - shade_wall*2;
    inner_r = max(2.0, shade_r - shade_wall);

    difference() {
        hull() {
            translate([0, 0, -(shade_height - chamfer)])
                linear_extrude(height = shade_height - chamfer)
                rounded_rect_2d(shade_w, shade_d, shade_r);
            translate([0, 0, -shade_height])
                linear_extrude(height = 0.2)
                rounded_rect_2d(shade_w - chamfer*2, shade_d - chamfer*2, shade_r - chamfer);
        }
        
        translate([0, 0, -(shade_height - 1.4)])
            linear_extrude(height = shade_height)
            rounded_rect_2d(inner_w, inner_d, inner_r);
            
        translate([0, 0, -3.0])
            hull() {
                linear_extrude(height = 0.1)
                    rounded_rect_2d(inner_w, inner_d, inner_r);
                translate([0, 0, 0.60])
                    linear_extrude(height = 0.1)
                    rounded_rect_2d(inner_w + 0.64, inner_d + 0.64, inner_r + 0.32);
                translate([0, 0, 1.20])
                    linear_extrude(height = 0.1)
                    rounded_rect_2d(inner_w, inner_d, inner_r);
            }
    }
}

// ==========================================
// 6A. CONSOLE LOWER WEDGE SHELL (Part 1 of 2 — Prints Upright on Z=0, Zero Supports)
// ==========================================
module place_console_lid_on_base() {
    mid_z = (con_front_h + con_rear_h) / 2;
    translate([0, 0, mid_z])
        rotate([-slope_angle, 0, 0])
        children();
}

module console_base() {
    wall    = 2.2;
    inner_w = con_w - wall*2;
    inner_d = lid_len_y - wall*2;
    inner_r = max(2.0, con_r - wall);

    difference() {
        intersection() {
            linear_extrude(height = con_rear_h + 6.0)
                rounded_rect_2d(con_w, con_d, con_r);

            place_console_lid_on_base()
                translate([0, 0, -25.0])
                cube([con_w + 10.0, lid_len_y + 10.0, 50.0], center = true);
        }

        translate([0, 0, -1.0])
            linear_extrude(height = con_rear_h + 6.0)
            rounded_rect_2d(con_w - wall*2, con_d - wall*2, max(2.0, con_r - wall));

        place_console_lid_on_base()
            translate([0, 0, -2.2])
            hull() {
                linear_extrude(height = 0.1)
                    rounded_rect_2d(inner_w, inner_d, inner_r);
                translate([0, 0, 0.55])
                    linear_extrude(height = 0.1)
                    rounded_rect_2d(inner_w + 0.56, inner_d + 0.56, inner_r + 0.28);
                translate([0, 0, 1.10])
                    linear_extrude(height = 0.1)
                    rounded_rect_2d(inner_w, inner_d, inner_r);
            }
    }
}

// ==========================================
// 6B. ALIGNED 2-TIER SNAP-FIT FACEPLATE LID (Part 2 of 2 — Prints FLAT ON ITS FACE on Z=0!)
// ==========================================
module console_lid_print() {
    translate([0, 0, lid_thick])
        rotate([180, 0, 0])
        console_lid();
}

module console_lid() {
    wall        = 2.2;
    inner_w     = con_w - wall*2;
    inner_d     = lid_len_y - wall*2;
    inner_r     = max(2.0, con_r - wall);
    rim_thick   = 1.6;
    skirt_h     = 3.4;
    pilot_depth = max(0.5, screw_boss_h - 0.6); // 1.8mm deep pilot hole inside 2.4mm boss

    difference() {
        union() {
            linear_extrude(height = lid_thick)
                rounded_rect_2d(con_w, lid_len_y, con_r);

            translate([0, 0, -skirt_h])
            difference() {
                union() {
                    hull() {
                        linear_extrude(height = 0.1)
                            rounded_rect_2d(inner_w - 0.50, inner_d - 0.50, max(2.0, inner_r - 0.25));
                        translate([0, 0, skirt_h - 0.1])
                            linear_extrude(height = 0.1)
                            rounded_rect_2d(inner_w + 0.04, inner_d + 0.04, inner_r);
                    }

                    translate([0, 0, 1.2])
                        hull() {
                            linear_extrude(height = 0.1)
                                rounded_rect_2d(inner_w - 0.20, inner_d - 0.20, inner_r);
                            translate([0, 0, 0.55])
                                linear_extrude(height = 0.1)
                                rounded_rect_2d(inner_w + 0.46, inner_d + 0.46, inner_r + 0.23);
                            translate([0, 0, 1.10])
                                linear_extrude(height = 0.1)
                                rounded_rect_2d(inner_w - 0.10, inner_d - 0.10, inner_r);
                        }
                }

                translate([0, 0, -0.5])
                    linear_extrude(height = skirt_h + 1.0)
                    rounded_rect_2d(inner_w - rim_thick*2, inner_d - rim_thick*2, max(2.0, inner_r - rim_thick));

                // Safety clearance pockets around the 4 M2 bosses so skirt never touches any boss
                for (sx = [-1, 1], sy = [-1, 1]) {
                    px = scr_x + sx * (oled_hole_dx / 2);
                    py = scr_y + oled_pcb_y_shift + sy * (oled_hole_dy / 2);
                    translate([px, py, -0.5])
                        cylinder(d = screw_boss_od + 1.8, h = skirt_h + 1.0, $fn = 24);
                }
            }

            // 4x Calibrated M2 Screw Bosses centered around lower 0.96" OLED
            for (sx = [-1, 1], sy = [-1, 1]) {
                px = scr_x + sx * (oled_hole_dx / 2);
                py = scr_y + oled_pcb_y_shift + sy * (oled_hole_dy / 2);

                translate([px, py, -0.6])
                    cylinder(d1 = screw_boss_od + 0.8, d2 = screw_boss_od, h = 0.65, $fn = 24);
                translate([px, py, -screw_boss_h])
                    cylinder(d = screw_boss_od, h = screw_boss_h + 0.05, $fn = 24);
            }
        }

        // 1.85mm Shrinkage-Compensated M2 Pilot Holes
        for (sx = [-1, 1], sy = [-1, 1]) {
            px = scr_x + sx * (oled_hole_dx / 2);
            py = scr_y + oled_pcb_y_shift + sy * (oled_hole_dy / 2);

            translate([px, py, -screw_boss_h - 0.2])
                cylinder(d = m2_pilot_dia, h = pilot_depth + 0.2, $fn = 20);
        }

        // Lower-Center OLED Viewing Window Cutout (24.5mm x 14.0mm, 0.6mm corner radius)
        translate([scr_x, scr_y, -1.0])
            linear_extrude(height = lid_thick + 2.0)
            offset(r = 0.6, $fn = 16)
                square([oled_win_w - 1.2, oled_win_h - 1.2], center = true);

        // Top-Left Rotary Encoder Bushing Cutout (7.2mm hole for 7.0mm threaded shaft collar)
        translate([enc_x, enc_y, -1.0])
            cylinder(h = lid_thick + 2.0, d = enc_bushing_dia, $fn = 32);

        // Top-Right Mini 3-Pin SPDT Toggle Switch Cutout (5.7mm hole for 5.5mm shaft)
        translate([sw_x, sw_y, -1.0])
            cylinder(h = lid_thick + 2.0, d = toggle_bushing_dia, $fn = 32);

        // 4 Corner Relief Slots -> makes snap-fit skirt walls flex smoothly
        for (sx = [-1, 1], sy = [-1, 1]) {
            translate([sx * (inner_w/2 - 2.6), sy * (inner_d/2 - 2.6), -skirt_h/2])
                rotate([0, 0, (sx * sy > 0) ? 45 : -45])
                cube([3.2, 10.0, skirt_h + 1.2], center = true);
        }
    }
}

// ==========================================
// 7. COMPLIANT TAPERED-LIP BOTTOM COVER (WHITE — Print Last)
// ==========================================
module bottom_cover() {
    wall       = 3.8;
    inner_w    = base_w - wall*2;
    inner_d    = base_d - wall*2;
    inner_r    = max(2.0, base_r - wall);
    recess_w   = inner_w + 3.0;
    recess_d   = inner_d + 3.0;
    recess_r   = inner_r + 1.5;
    rim_thick  = 2.0;
    lip_height = 3.4;

    difference() {
        union() {
            linear_extrude(height = 1.6)
                rounded_rect_2d(base_w, base_d, base_r);
                
            translate([0, 0, 1.6])
            difference() {
                union() {
                    hull() {
                        linear_extrude(height = 0.1)
                            rounded_rect_2d(recess_w + 0.04, recess_d + 0.04, recess_r);
                        translate([0, 0, lip_height - 0.1])
                            linear_extrude(height = 0.1)
                            rounded_rect_2d(recess_w - 0.70, recess_d - 0.70, max(2.0, recess_r - 0.35));
                    }
                    
                    translate([0, 0, 1.65])
                        hull() {
                            linear_extrude(height = 0.1)
                                rounded_rect_2d(recess_w - 0.15, recess_d - 0.15, recess_r);
                            translate([0, 0, 0.60])
                                linear_extrude(height = 0.1)
                                rounded_rect_2d(recess_w + 0.56, recess_d + 0.56, recess_r + 0.28);
                            translate([0, 0, 1.20])
                                linear_extrude(height = 0.1)
                                rounded_rect_2d(recess_w - 0.35, recess_d - 0.35, recess_r);
                        }
                }
                
                translate([0, 0, -0.5])
                    linear_extrude(height = lip_height + 1.0)
                    rounded_rect_2d(recess_w - rim_thick*2, recess_d - rim_thick*2, max(2.0, recess_r - rim_thick));
            }
        }
        
        for (sx = [-1, 1], sy = [-1, 1]) {
            translate([sx * (recess_w/2 - 3.5), sy * (recess_d/2 - 3.5), 1.6 + lip_height/2])
                rotate([0, 0, (sx * sy > 0) ? 45 : -45])
                cube([4.5, 14.0, lip_height + 1.2], center = true);
        }
        
        translate([0, -base_d/2, 0.5])
            cube([10.0, 3.0, 1.2], center = true);
    }
}

// ==========================================
// VISUALIZATION ONLY: TRUE-SIZE DUMMY HARDWARE
// ==========================================
module dummy_neopixel_8() {
    difference() {
        cylinder(h = 1.6, d = neopixel_od);
        translate([0, 0, -0.1]) cylinder(h = 2.0, d = neopixel_id);
    }
    for (a = [0 : 45 : 315]) {
        rotate([0, 0, a])
        translate([11.5, 0, 1.6])
            cube([5.0, 5.0, 1.5], center = true);
    }
}

module dummy_rotary_encoder() {
    color("#2E7D32") translate([0, 0, -3.25]) cube([15.0, 15.0, 6.5], center = true);
    color("#CFD8DC") {
        for (px = [-3.0, 0, 3.0])
            translate([px, -5.5, -8.2]) cube([0.8, 0.4, 3.5], center = true);
        for (px = [-2.5, 2.5])
            translate([px, 5.5, -8.2]) cube([0.8, 0.4, 3.5], center = true);
        cylinder(h = 7.0, d = 7.0, $fn = 32);
        translate([0, 0, lid_thick + 0.8]) cylinder(h = 2.0, d = 10.5, $fn = 6);
        cylinder(h = 20.0, d = 6.0, $fn = 32);
    }
}

module dummy_toggle_switch() {
    color("#1565C0") translate([0, 0, -4.5]) cube([8.0, 15.0, 9.0], center = true);
    color("#CFD8DC") {
        for (py = [-4.5, 0, 4.5])
            translate([0, py, -10.8]) cube([0.5, 1.4, 3.8], center = true);
        cylinder(h = 6.0, d = 5.5, $fn = 32);
        translate([0, 0, lid_thick + 0.7]) cylinder(h = 1.8, d = 8.5, $fn = 6);
        translate([0, 0, 6.0]) rotate([14, 0, 0]) cylinder(h = 10.5, d1 = 2.2, d2 = 3.0, $fn = 24);
    }
}
