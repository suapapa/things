difference() {
    union() {
        cylinder(25, 40, 30-10, $fn=18);
        logo();
    }
    #translate([0, 0, 5])
        cylinder(75, 28/2, 33/2, $fn=100);
    translate([-2, 5, 3]) cube([4, 60, 30]);
}

module logo() {
    translate([0, 2, 13]) rotate([90,0,0])
        linear_extrude(38) scale(0.2) import("nmixx_logo.svg", center=true);
}