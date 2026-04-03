// Boat windshield phone holder for iPhone 16 Pro Max in OtterBox case
// Generated for adhesive windshield mounting, vertical orientation, snug fit, with charging cable slot.
//
// Export instructions:
// 1) Open in OpenSCAD.
// 2) Set part = "cradle", "base", or "knob" near the bottom.
// 3) Render (F6) and export STL.
// 4) Print cradle on its back, base on its flat adhesive pad, knob on its side or upright.
//
// Hardware:
// - 1x M5 x 40 mm bolt
// - 1x M5 nyloc nut
// - 2x M5 washers (recommended)
// - 1x piece 3M VHB tape for base pad
//
// Notes:
// - This is sized for a snug iPhone 16 Pro Max fit in a bulky OtterBox-style case.
// - Tweak phone_w / phone_t below if your exact case is unusually thicker or slimmer.

$fn = 72;

// ----------- user-tweak dimensions -----------
phone_w = 86.0;      // phone+case width in mm (snug)
phone_h = 171.0;     // phone+case height in mm
phone_t = 16.0;      // phone+case thickness in mm
clearance = 0.8;     // overall extra room for snug fit
wall = 4.0;          // structural wall thickness
back = 4.0;          // back plate thickness
lip_h = 14.0;        // bottom front-retention lip height
side_rail_w = 10.0;  // side rail width seen from front
rail_depth = 13.5;   // how far side rails wrap over phone thickness
open_top_gap = 22.0; // open area at top for easy insertion
open_side_gap = 58.0;// side opening length to ease phone snap-in
cable_slot_w = 16.0; // cable slot width
cable_slot_h = 9.0;  // cable slot height
cable_relief_w = 26.0;
cradle_corner_r = 7.0;

// Hinge
hinge_bolt_d = 5.4;
hinge_outer_d = 20.0;
hinge_width = 14.0;
hinge_gap = 0.6;
knob_d = 28.0;
knob_th = 9.0;

// Base / adhesive pad
pad_w = 78.0;
pad_h = 56.0;
pad_t = 6.0;
adhesive_recess = 1.2; // shallow pocket for VHB
wedge_back_h = 38.0;
wedge_front_h = 18.0;
base_arm_t = 10.0;
base_arm_w = 24.0;

// ----------- derived -----------
inner_w = phone_w + clearance;
inner_h = phone_h + clearance;
inner_t = phone_t + clearance;
cradle_w = inner_w + 2*wall;
cradle_h = inner_h + wall + 6;
cradle_t = back + inner_t;

module rounded_rect_2d(w,h,r){
    hull(){
        for (x=[-w/2+r,w/2-r])
            for (y=[-h/2+r,h/2-r])
                translate([x,y]) circle(r=r);
    }
}

module cradle(){
    difference(){
        union(){
            // Back plate
            linear_extrude(height=back)
                rounded_rect_2d(cradle_w, cradle_h, cradle_corner_r);

            // Left rail
            translate([-cradle_w/2 + side_rail_w/2, 0, back])
                cube([side_rail_w, cradle_h, rail_depth], center=true);

            // Right rail with a side opening in the middle for easier snap-in.
            translate([cradle_w/2 - side_rail_w/2, (cradle_h-open_side_gap)/4, back])
                cube([side_rail_w, (cradle_h-open_side_gap)/2, rail_depth], center=true);
            translate([cradle_w/2 - side_rail_w/2, -(cradle_h-open_side_gap)/4, back])
                cube([side_rail_w, (cradle_h-open_side_gap)/2, rail_depth], center=true);

            // Bottom lip
            translate([0, -cradle_h/2 + lip_h/2, back + rail_depth/2])
                cube([cradle_w - 2.2*wall, lip_h, rail_depth], center=true);

            // Top short keepers
            keeper_h = 14.0;
            keeper_y = cradle_h/2 - keeper_h/2;
            translate([-cradle_w/2 + side_rail_w/2, keeper_y, back + rail_depth/2])
                cube([side_rail_w, keeper_h, rail_depth], center=true);
            translate([ craddle_sign_fix(), keeper_y, back + rail_depth/2])
                cube([side_rail_w, keeper_h, rail_depth], center=true);

            // Rear hinge lug on cradle
            translate([0, cradle_h/2 + hinge_width/2 + 4, cradle_t/2])
                rotate([90,0,0])
                difference(){
                    cylinder(d=hinge_outer_d, h=hinge_width, center=true);
                    cylinder(d=hinge_bolt_d, h=hinge_width + 2, center=true);
                }

            // Support rib from cradle to hinge
            hull(){
                translate([0, cradle_h/2 - 8, back/2]) cube([34, 4, back], center=true);
                translate([0, cradle_h/2 + 8, cradle_t/2]) cube([24, 4, 16], center=true);
            }
        }

        // Finger relief near top opening
        translate([0, cradle_h/2 - open_top_gap/2, back + rail_depth/2 + 0.1])
            cube([inner_w - 22, open_top_gap, rail_depth + 2], center=true);

        // Charging cable slot through bottom lip and back
        translate([0, -cradle_h/2 + cable_slot_h/2 + 1.0, rail_depth/2 + back/2])
            cube([cable_slot_w, cable_slot_h, rail_depth + back + 2], center=true);

        // Wider cable relief pocket on rear
        translate([0, -cradle_h/2 + 10, back/2])
            cube([cable_relief_w, 18, back + 1], center=true);

        // Drain slots
        for (x=[-22,0,22])
            translate([x, -cradle_h/2 + 8, back/2])
                cube([8, 12, back + 1], center=true);
    }
}

function craddle_sign_fix() = cradle_w/2 - side_rail_w/2; // avoids duplicated literal

module base(){
    difference(){
        union(){
            // Adhesive pad with wedge profile
            hull(){
                translate([0, -pad_h/2, 0]) cube([pad_w, 0.1, wedge_front_h], center=false);
                translate([0, pad_h/2-0.1, 0]) cube([pad_w, 0.1, wedge_back_h], center=false);
            }
            // Pad thickness below wedge for stronger adhesive base
            translate([0,0,-pad_t]) cube([pad_w, pad_h, pad_t], center=false);

            // Arm leading to double hinge ears
            arm_y = pad_h + 2;
            hull(){
                translate([pad_w/2 - base_arm_w/2, pad_h-6, wedge_back_h-6])
                    cube([base_arm_w, 8, 12], center=false);
                translate([pad_w/2 - base_arm_w/2, arm_y, wedge_back_h+2])
                    cube([base_arm_w, 10, base_arm_t], center=false);
            }

            // Double hinge ears
            ear_y = arm_y + 12;
            ear_z = wedge_back_h + base_arm_t/2 + 2;
            translate([pad_w/2, ear_y, ear_z])
                rotate([90,0,0])
                difference(){
                    cylinder(d=hinge_outer_d, h=hinge_width, center=true);
                    cylinder(d=hinge_bolt_d, h=hinge_width + 2, center=true);
                }
            translate([pad_w/2, ear_y + hinge_width + hinge_gap, ear_z])
                rotate([90,0,0])
                difference(){
                    cylinder(d=hinge_outer_d, h=hinge_width, center=true);
                    cylinder(d=hinge_bolt_d, h=hinge_width + 2, center=true);
                }
        }

        // Adhesive recess under pad for VHB tape placement
        translate([3,3,-pad_t])
            cube([pad_w-6, pad_h-6, adhesive_recess], center=false);
    }
}

module knob(){
    difference(){
        union(){
            cylinder(d=knob_d, h=knob_th, center=true);
            for(a=[0:60:300])
                rotate([0,0,a]) translate([knob_d/2-3.5,0,0])
                    cylinder(d=6, h=knob_th, center=true);
        }
        cylinder(d=hinge_bolt_d+0.4, h=knob_th+2, center=true);
        // nut trap on one side for an M5 hex nut (optional)
        translate([0,0,-knob_th/4])
            cylinder(d=8.3/cos(30), h=4.5, $fn=6, center=true);
    }
}

// ---------- choose part ----------
part="cradle"; // "cradle", "base", or "knob"

if (part == "cradle") cradle();
if (part == "base") base();
if (part == "knob") knob();
