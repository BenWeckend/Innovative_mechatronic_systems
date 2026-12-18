eps = 0.0003;

$fa = 3;
$fn = 24;

module xyccube(x, y, z) 
{
    translate([-x/2, -y/2, 0]) cube([x, y, z]);
}

difference() {
    translate([0, 0, -3])
        xyccube(45.2, 22, 11);
    translate([1 + eps,0,2 + eps])
        xyccube(43.2, 18.4, 6);
    translate([0, 0, -2])
        xyccube(20, 22 + 2 * eps, 2);
    translate([10, 11+eps, -1])
        rotate([90,0,0])
            cylinder(h=22 + 2*eps, r=1);
    translate([-10, 11+eps, -1])
        rotate([90,0,0])
            cylinder(h=22 + 2*eps, r=1);
}

translate([-19, 0, 2])
    xyccube(5, 10, 2);

translate([-19, 0, 6])
    xyccube(5, 10, 2);

