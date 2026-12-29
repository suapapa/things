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
        scale(logo_scale) nmixx_logo();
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

// Centered NMIXX outlines in mm. No external files required.
module nmixx_logo() {
    // N
    polygon([
        [-74.3516615, -30.7787705], [-68.5361095, -30.7787705], [-68.5361095, 23.5409015],
        [-62.9632795, 19.4077535], [-62.9632795, -30.7787555], [-57.1480935, -30.7787555],
        [-57.1480935, 30.7746045], [-62.9632795, 30.7746045], [-62.9632795, 26.6478195],
        [-68.5280075, 30.7746045], [-68.5360945, 30.7636645], [-68.5360945, 30.7830735],
        [-74.3516615, 30.7830735]
    ]);
    // M
    polygon([
        [-43.6568375, -30.7785105], [-37.8416515, -30.7785105], [-37.8416515, 23.5387035],
        [-32.6113815, 19.6599195], [-32.6113815, -30.5615155], [-26.7961955, -30.5615155],
        [-26.7961955, 19.5826645], [-21.4477305, 23.5492935], [-21.4477305, -30.7830735],
        [-15.6325455, -30.7830735], [-15.6325455, 30.7829975], [-21.4478375, 30.7829975],
        [-21.4478375, 30.7720565], [-21.4558335, 30.7829975], [-29.6515575, 24.7049945],
        [-37.8416515, 30.7787705], [-37.8416515, 30.7829665], [-43.6568375, 30.7829665]
    ]);
    // I
    polygon([
        [0.2426375, -30.7785105], [6.0578235, -30.7785105], [6.0578235, 30.7162855],
        [0.2426375, 30.7162855]
    ]);
    // X
    polygon([
        [21.8659285, -30.7545545], [27.6811295, -30.7545545], [27.6811295, -2.6505205],
        [32.5272295, -7.8448105], [32.5272295, -30.7785415], [38.3424305, -30.7785415],
        [38.3424305, -2.6046525], [32.5960315, -2.6046525], [32.5960315, 2.6090475],
        [38.3424305, 2.6090475], [38.3424305, 30.7829365], [32.5272295, 30.7829365],
        [32.5272295, 2.6820605], [27.6811295, 7.8439105], [27.6811295, 30.7829365],
        [21.8659285, 30.7829365], [21.8659285, 2.6330335], [27.6384505, 2.6330335],
        [27.6384505, -2.6046525], [21.8659285, -2.6046525]
    ]);
    // X
    polygon([
        [57.8751605, -30.7785415], [63.6903615, -30.7785415], [63.6903615, -7.8448105],
        [68.5364615, -2.6505205], [68.5364615, -30.7545545], [74.3516615, -30.7545545],
        [74.3516615, -2.6046525], [68.5791395, -2.6046525], [68.5791395, 2.6330335],
        [74.3516615, 2.6330335], [74.3516615, 30.7829365], [68.5364615, 30.7829365],
        [68.5364615, 7.8439105], [63.6903615, 2.6820605], [63.6903615, 30.7829365],
        [57.8751605, 30.7829365], [57.8751605, 2.6090475], [63.6215595, 2.6090475],
        [63.6215595, -2.6046525], [57.8751605, -2.6046525]
    ]);
}
