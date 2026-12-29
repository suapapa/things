// NMIXX lightstick stand v3 — separable base and logo for glue-in assembly.
part = "combined"; // ["combined", "base", "logo"]

front = -40;
height = 22;
edge_r = 4;
body_color = "#274968";
logo_color = "#e3f5f9";

// Logo & glue-in pocket parameters (mm)
logo_z = 10;
logo_scale = 0.295;
logo_offset = 0.12;      // Keep >= 0.12 so raw SVG pinches inside "X" stay connected.
logo_clearance = 0.20;   // XY clearance per side inside the base pocket for FDM glue fit.
recess_depth = 1.0;      // Perpendicular pocket depth into the 3:4 front face.
logo_protrusion = 2.0;   // Visible logo height above the front face.
logo_thickness = recess_depth + logo_protrusion;

if (part == "base") {
    base();
} else if (part == "logo") {
    logo_flat();
} else {
    // Embed 0.05 mm into the pocket floor to avoid coplanar faces in combined STL.
    union() {
        base();
        logo_placed(embed = 0.05);
    }
}

module base() {
    difference() {
        color(body_color) hull() {
            cylinder(height, 40, 20, $fn = 100);
            multmatrix([[1, 0, 0, 0], [0, 1, 0.75, front], [0, 0, 1, 0]])
                linear_extrude(1, scale = [57/58, 1])
                    translate([-29, 0]) square([58, 1]);

            // Keep the roundover tangent to the 3:4 face and the flat top.
            for (x = [-24, 24])
                translate([x, front + 0.75 * height + edge_r / 2, height - edge_r])
                    let($fn = 64) sphere(edge_r / cos(180 / $fn));
        }
        color(body_color) translate([0, 0, 5]) cylinder(75, 28/2, 33/2, $fn = 100);
        color(body_color) translate([-2, 5, 3]) cube([4, 60, 30]);
        logo_pocket();
    }
}

module logo_2d(extra_offset = 0) {
    offset(delta = logo_offset + extra_offset)
        scale(logo_scale) import("nmixx_logo.svg", center = true);
}

// Rigid orthonormal frame aligned to the 3:4 sloped front face (unit normal [0, -0.8, 0.6]).
module place_on_front() {
    multmatrix([[1, 0, 0, 0],
                [0, 0.6, -0.8, front + 0.75 * logo_z],
                [0, 0.8,  0.6, logo_z],
                [0, 0, 0, 1]])
        children();
}

module logo_pocket() {
    color(body_color)
        place_on_front()
            translate([0, 0, -recess_depth])
                linear_extrude(recess_depth + 1)
                    logo_2d(logo_clearance);
}

module logo_flat() {
    color(logo_color)
        linear_extrude(logo_thickness)
            logo_2d(0);
}

module logo_placed(embed = 0) {
    color(logo_color)
        place_on_front()
            translate([0, 0, -recess_depth - embed])
                linear_extrude(logo_thickness + embed)
                    logo_2d(0);
}
