// ==========================================
// Complete Modular Rounded-Rectangle U-Arch Bedside Lamp
// - FIXED FLOATING BOSSES: top_console is now a 2-Piece Support-Free Snap-Fit Assembly:
//   1. console_base -> Lower sloped wedge shell (prints upright flat on Z=0, zero supports)
//   2. console_lid  -> Sloped OLED + M274 faceplate (prints FLAT ON ITS FACE on Z=0 so all
//                      4x M2 screw bosses & compliant snap-fit skirt grow straight UP!)
// - Calibrated to your exact OLED specs (23.0x23.7mm holes, +1.5mm Y shift, 1.85mm pilots)
// ==========================================

/* [Render Selection] */
part = "exploded"; // "assembly", "exploded", "print_white", "print_addons", "print_orange",
                   // or single: "base", "pole_extender", "u_tube", "led_cap",
                   //            "lamp_shade", "console_base", "console_lid", "bottom_cover"

include_extender     = true;  // Include pole_extender in "assembly" and "exploded" views
include_top_console  = true;  // Include 2-piece snap-fit OLED/M274 console ON TOP of base (+Y)
include_bottom_cover = false; // Set true when ready to include bottom_cover in "print_white"

/* [1. Rounded-Rectangle Base & USB-C Dimensions (mm)] */
base_w         = 66.0;  // Base width (X)
base_d         = 78.0;  // Base depth (Y)
base_r         = 14.0;  // Base corner rounding radius
base_height    = 20.0;  // Base height (16.8mm clear internal headroom)
usb_cut_w      = 14.0;  // Rear (-Y) USB-C width
usb_cut_h      = 10.5;  // Rear (-Y) USB-C opening height

/* [2. Rounded-Rectangle U-Arch, Extender & Pouch Dimensions (mm)] */
tube_w         = 10.5;  // U-arch & extender width (X)
tube_d         = 10.5;  // U-arch & extender depth (Y)
tube_fillet    = 3.0;   // Edge rounding radius (4.5mm flat bed strip on Z=0)
stem_height    = 88.0;  // U-tube vertical riser height before top U-bend
bend_radius    = 27.5;  // Smooth top U-bend radius (55mm center-to-center reach)
drop_height    = 10.0;  // Short downward drop into LED cap
wire_ch_size   = 5.4;   // Enclosed internal wire tunnel
pouch_depth    = 12.0;  // Deep solid slide-in pouch inside lamp_base
pouch_wall     = 3.0;   // Thick outer reinforcement wall around base pouch
ext_height     = 50.0;  // Extra height added by pole_extender (adjust to taste)

/* [3. Rounded-Rectangle Light Head Dimensions (mm)] */
shade_w        = 38.0;  // Shade outer width (X) -> 35.0mm flat inner pocket for 32mm ring
shade_d        = 38.0;  // Shade outer depth (Y)
shade_r        = 9.0;   // Shade corner rounding radius
shade_height   = 30.0;  // Shade height
shade_wall     = 1.5;   // Translucent White PLA/PETG wall thickness (1.2mm to 1.5mm)

/* [4. 2-Piece Snap-Fit OLED & M274 Top Console Dimensions (mm)] */
con_w               = 58.0;  // Console outer width (fits inside 62.8mm flat top of base)
con_d               = 44.0;  // Console outer depth on top of base (clears pole at -27.5mm)
con_r               = 9.0;   // Console corner radius
con_front_h         = 8.5;   // Front (+Y) edge height of wedge
con_rear_h          = 23.5;  // Rear (-Y) edge height of wedge (creates clean ~20-deg viewing slope)
lid_thick           = 1.6;   // Faceplate thickness (prints flat on bed)

// Exact Caliper Measurements from Your Test Lid:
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

m274_shaft_dia      = 6.2;   // Calibrated M274 rotary encoder shaft diameter

/* [5. 8-LED NeoPixel Ring & Fit Tolerances (mm)] */
neopixel_od    = 30.0;  // 8-LED NeoPixel outer diameter (fits up to 32.5mm inside shade)
neopixel_id    = 16.0;  // 8-LED NeoPixel inner diameter
tolerance      = 0.25;  // Easy slide-in clearance for U-tube & extender pouches

$fn = 64;

// Calculated console slope geometry (so lid mates flush onto wedge base)
slope_rise  = con_rear_h - con_front_h;                     // 15.0 mm rise
slope_run   = con_d;                                        // 44.0 mm run
slope_angle = atan2(slope_rise, slope_run);                 // ~18.8 deg gentle reading tilt
lid_len_y   = sqrt(slope_run*slope_run + slope_rise*slope_rise); // ~46.5 mm true sloped length

// Calculated assembly coordinates
stem_y   = -27.5;                                       // Rear pole at -Y
socket_y = stem_y + bend_radius * 2;                    // Front light head at +27.5mm (+Y)
con_y    = 14.5;                                        // Center of top_console on forward base deck (+Y)
ext_z    = include_extender ? ext_height : 0.0;         // Extra height offset when extender is used
cap_z    = base_height + ext_z + stem_height - drop_height;

// --- MAIN RENDER LOGIC ---
if (part == "assembly") {
    color("#FF6B00") lamp_base();
    
    if (include_extender) {
        color("#FF6B00") translate([0, stem_y, base_height]) pole_extender();
    }
    
    color("#FF6B00") translate([0, stem_y, base_height + ext_z]) u_tube();
    
    translate([0, socket_y, cap_z]) {
        color("#FF6B00") led_cap();
        color("#FFFFFF", 0.85) translate([0, 0, -9.0]) lamp_shade();
        color("#FF3B30", 0.95) translate([0, 0, -9.0 - shade_height + 1.4]) dummy_neopixel_8();
    }
    
    if (include_top_console) {
        translate([0, con_y, base_height]) {
            color("#FF6B00") console_base();
            color("#FF6B00") place_console_lid_on_base() console_lid();
        }
    }
    
    color("#FFFFFF") translate([0, 0, -1.6]) bottom_cover();

} else if (part == "exploded") {
    color("#FFFFFF") translate([0, 0, -18.0]) bottom_cover();
    color("#FF6B00") lamp_base();
    
    if (include_top_console) {
        translate([0, con_y, base_height + 14.0]) {
            color("#FF6B00") console_base();
            color("#FF6B00") translate([0, 0, 18.0]) place_console_lid_on_base() console_lid();
        }
    }
    
    if (include_extender) {
        color("#FF6B00") translate([0, stem_y, base_height + 18.0]) pole_extender();
    }
    
    color("#FF6B00") translate([0, stem_y, base_height + ext_z + (include_extender ? 38.0 : 20.0)]) u_tube();
    
    translate([0, socket_y, cap_z + (include_extender ? 24.0 : 6.0)]) {
        color("#FF6B00") led_cap();
        color("#FF3B30", 0.95) translate([0, 0, -32.0]) dummy_neopixel_8();
        color("#FFFFFF", 0.88) translate([0, 0, -48.0]) lamp_shade();
    }

} else if (part == "print_white") {
    color("#FFFFFF") {
        translate([include_bottom_cover ? -35 : 0, 0, 0]) lamp_shade_print();
        if (include_bottom_cover) {
            translate([30, 0, 0]) bottom_cover();
        }
    }

} else if (part == "print_addons") {
    // NEW MODULAR ADD-ONS BATCH — ALL FLAT ON Z=0, ZERO SUPPORTS, NO FLOATING BOSSES!
    color("#FF6B00") {
        translate([-48, 0, 0])  pole_extender_print();
        translate([0, 26, 0])   console_base();
        translate([0, -28, 0])  console_lid_print();
    }

} else if (part == "print_orange") {
    color("#FF6B00") {
        translate([-42, 32, 0])   lamp_base_print();
        translate([35, 38, 0])    led_cap_print();
        translate([-15, -48, 0])  u_tube_print();
    }

} else if (part == "base") {
    color("#FF6B00") lamp_base_print();
} else if (part == "pole_extender") {
    color("#FF6B00") pole_extender_print();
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
// 2. STRAIGHT POLE EXTENDER (With Bottom Plug + Top Pouch)
// ==========================================
module pole_extender_print() {
    translate([0, 0, tube_w/2])
        rotate([0, 90, 0])
        pole_extender();
}

// ==========================================
// SNAP-FIT STRAIGHT POLE EXTENDER (Prints Flat on Z=0, Zero Supports!)
// - Bottom Plug: Dual spring-slotted cantilevers that snap-lock underneath the base pouch!
// - Top Socket: Dual spring-slotted walls with inward detent teeth that click into u_tube!
// ==========================================
// ==========================================
// HYBRID POLE EXTENDER (Prints Flat on Z=0, Zero Supports!)
// - Bottom Plug: Solid 10.5x10.5mm friction/glue plug for your existing lamp_base pouch
// - Top Socket: Spring-slotted ±X snap-fit walls with inward detent teeth for u_tube
// ==========================================
module pole_extender() {
    plug_len    = 11.0; // Solid bottom plug for existing lamp_base pouch (friction/glue)
    pouch_len   = 11.5; // Snap-fit receiving socket for existing u_tube bottom stem
    ext_wall    = 2.6;
    snap_tol    = 0.14; // Tight zero-wobble clearance for top snap socket
    sock_w      = tube_w + snap_tol*2;
    sock_d      = tube_d + snap_tol*2;
    outer_w     = sock_w + ext_wall*2;
    outer_d     = sock_d + ext_wall*2;

    difference() {
        union() {
            // 1. Solid bottom male plug (friction/glue fit into existing base pouch)
            translate([0, 0, -plug_len])
                linear_extrude(height = plug_len + 0.2)
                rounded_rect_2d(tube_w, tube_d, tube_fillet);

            // 2. Main vertical riser body
            linear_extrude(height = ext_height - pouch_len + 0.2)
                rounded_rect_2d(tube_w, tube_d, tube_fillet);

            // 3. Tapered collar into top snap-fit receiving pouch (prints support-free!)
            translate([0, 0, ext_height - pouch_len - 3.5])
                hull() {
                    linear_extrude(height = 0.2)
                        rounded_rect_2d(tube_w, tube_d, tube_fillet);
                    translate([0, 0, 3.5])
                        linear_extrude(height = pouch_len)
                        rounded_rect_2d(outer_w, outer_d, tube_fillet + ext_wall);
                }
        }

        // 4. Continuous internal wire channel (5.4mm rounded square)
        translate([0, 0, -plug_len - 1.0])
            linear_extrude(height = ext_height + plug_len + 2.0)
            rounded_rect_2d(wire_ch_size, wire_ch_size, 1.5);

        // 5. Top receiving socket for existing U-tube stem
        translate([0, 0, ext_height - pouch_len])
            linear_extrude(height = pouch_len + 1.0)
            rounded_rect_2d(sock_w, sock_d, tube_fillet);

        // 6. Top Socket Cantilever Flex Slots (lets ±X socket walls flex open during snap-in)
        for (sy = [-1, 1]) {
            translate([0, sy * 2.8, ext_height - pouch_len/2 + 0.5])
                cube([outer_w + 4.0, 1.1, pouch_len - 1.5], center = true);
        }
    }

    // 7. Inward Detent Teeth inside Top Socket (±X walls, 7.0mm below top rim)
    for (sx = [-1, 1]) {
        translate([sx * (sock_w/2), 0, ext_height - 7.0])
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
//     - Open sloped top with internal retention groove for snap-fit console_lid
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
        // Outer wedge body with clean sloped top rim
        intersection() {
            linear_extrude(height = con_rear_h + 6.0)
                rounded_rect_2d(con_w, con_d, con_r);

            // Sloped top cutting plane
            place_console_lid_on_base()
                translate([0, 0, -25.0])
                cube([con_w + 10.0, lid_len_y + 10.0, 50.0], center = true);
        }

        // Open hollow interior cavity (hides single drilled hole in lamp_base)
        translate([0, 0, -1.0])
            linear_extrude(height = con_rear_h + 6.0)
            rounded_rect_2d(con_w - wall*2, con_d - wall*2, max(2.0, con_r - wall));

        // Internal snap-fit retention groove around the upper sloped rim (1.8mm below top edge)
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
// 6B. CONSOLE SNAP-FIT FACEPLATE LID (Part 2 of 2 — Prints FLAT ON ITS FACE on Z=0!)
//     - Zero floating holes: all 4x M2 bosses & compliant snap skirt grow straight UP!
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

    // Screen & M274 positions in faceplate local coordinates
    scr_x = -11.0;
    scr_y = -1.5;
    enc_x =  17.5;
    enc_y =  -4.0;

    difference() {
        union() {
            // 1. Flat outer faceplate (sits flush on Z=0 when flipped for printing)
            linear_extrude(height = lid_thick)
                rounded_rect_2d(con_w, lid_len_y, con_r);

            // 2. Compliant tapered-lip snap skirt with detent bead (grows straight UP when printing!)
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

                    // Detent bead locking into console_base groove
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

                // Hollow center of snap skirt
                translate([0, 0, -0.5])
                    linear_extrude(height = skirt_h + 1.0)
                    rounded_rect_2d(inner_w - rim_thick*2, inner_d - rim_thick*2, max(2.0, inner_r - rim_thick));
            }

            // 3. 4x Calibrated M2 Screw Bosses (grow straight UP from build plate during printing!)
            for (sx = [-1, 1], sy = [-1, 1]) {
                px = scr_x + sx * (oled_hole_dx / 2);
                py = scr_y + oled_pcb_y_shift + sy * (oled_hole_dy / 2);

                translate([px, py, -0.6])
                    cylinder(d1 = screw_boss_od + 0.8, d2 = screw_boss_od, h = 0.65, $fn = 24);
                translate([px, py, -screw_boss_h])
                    cylinder(d = screw_boss_od, h = screw_boss_h + 0.05, $fn = 24);
            }
        }

        // 4. 1.85mm Shrinkage-Compensated M2 Pilot Holes
        for (sx = [-1, 1], sy = [-1, 1]) {
            px = scr_x + sx * (oled_hole_dx / 2);
            py = scr_y + oled_pcb_y_shift + sy * (oled_hole_dy / 2);

            translate([px, py, -screw_boss_h - 0.2])
                cylinder(d = m2_pilot_dia, h = pilot_depth + 0.2, $fn = 20);
        }

        // 5. OLED Viewing Window Cutout (24.5mm x 14.0mm, 0.6mm corner radius)
        translate([scr_x, scr_y, -1.0])
            linear_extrude(height = lid_thick + 2.0)
            offset(r = 0.6, $fn = 16)
                square([oled_win_w - 1.2, oled_win_h - 1.2], center = true);

        // 6. M274 Rotary Encoder Shaft Cutout (6.2mm)
        translate([enc_x, enc_y, -1.0])
            cylinder(h = lid_thick + 2.0, d = m274_shaft_dia, $fn = 32);

        // 7. 4 Corner Relief Slots -> makes snap-fit skirt walls flex smoothly without cracking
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
// VISUALIZATION ONLY: 8-LED NEOPIXEL RING (LEDs Facing UP)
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