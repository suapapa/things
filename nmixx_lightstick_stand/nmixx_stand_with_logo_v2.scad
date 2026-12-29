front = -40;
height = 22;
edge_r = 4;
body_color = "#274968";

difference() {
    union() {
        color(body_color) hull() {
            cylinder(height, 40, 20, $fn=100);
            multmatrix([[1, 0, 0, 0], [0, 1, 0.75, front], [0, 0, 1, 0]])
                linear_extrude(1, scale=[57/58, 1])
                    translate([-29, 0]) square([58, 1]);

            // Keep the roundover tangent to the 3:4 face and the flat top.
            for (x = [-24, 24])
                translate([x, front + 0.75*height + edge_r/2, height - edge_r])
                    let($fn=64) sphere(edge_r / cos(180/$fn));
        }
        color("#e3f5f9") logo();
    }
    color(body_color) translate([0, 0, 5]) cylinder(75, 28/2, 33/2, $fn=100);
    color(body_color) translate([-2, 5, 3]) cube([4, 60, 30]);
}

module logo() {
    logo_z = 10;
    // Follow the 3:4 face slope and raise the strokes at 45 degrees for printing.
    multmatrix([[1, 0, 0, 0],
                [0, 0.6, -0.8, front + 0.75*logo_z],
                [0, 0.8,  0.8, logo_z],
                [0, 0, 0, 1]])
        translate([0, 0, -0.2])
            linear_extrude(2.2)
                offset(delta=0.12)
                    scale(0.295) import("nmixx_logo.svg", center=true);
}
