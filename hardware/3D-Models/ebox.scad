eps = 0.0003;

$fa = 3;
$fn = 24;


module xyccube(x, y, z) 
{
    translate([-x/2, -y/2, 0]) cube([x, y, z]);
}



width = 50;
length = 80;
height = 20;
wall = 1;
strap = 22;

module strap_clip()
{
    translate([0, 0, -1])
    difference() 
    {
        union() 
        {
            cube([strap, width, 2 + 2 * wall], center=true);
            translate([ strap/2, width/2, 0])
                rotate([90,0,0])
                    cylinder(h=width, r=1+wall);
            translate([-strap/2, width/2, 0])
                rotate([90,0,0])
                    cylinder(h=width, r=1+wall);
        }
        cube([strap, width+2*eps, 2], center=true);
        translate([ strap/2, width/2 + eps, 0])
            rotate([90,0,0])
                cylinder(h=width + 2*eps, r=1);
        translate([-strap/2, width/2 + eps, 0])
            rotate([90,0,0])
                cylinder(h=width + 2*eps, r=1);        
    }
}

module nano()
{
    buffer = 0.5;
    xyccube(43.2 + buffer, 18.4 + buffer, 2+eps);
    translate([2.6, 0, -1])
        xyccube(38, 13, 1);
    translate([2.6, 0,  2])
        xyccube(38, 13, 1);
    
    translate([20, 0, 2])
        xyccube(10,7,4);
    translate([15, 3.5,4])
        rotate([0,90,0])
            cylinder(h=10, r=2);
    translate([15,-3.5,4])
        rotate([0,90,0])
            cylinder(h=10, r=2);
}

module box()
{
    difference()
    {
        xyccube(length, width, height);
        translate([0,0,wall + eps])
            xyccube(length - 2*wall, width - 2*wall, height - wall);
        translate([16,0,height/2])
            nano();    
    }
    
    difference()
    {
        union()
        {
            translate([-4, 0, wall])
                xyccube(6, 22, 11);
            translate([37-eps, 9, wall])
                xyccube(6, 4, 11);
            translate([37-eps,-9, wall])
                xyccube(6, 4, 11);
        }
        translate([16,0,height/2])
            nano();
    }    
    
    strap_gap = length/2 - strap/2 - wall - 1;
    translate([ strap_gap, 0, 0])
        strap_clip();
    translate([-strap_gap, 0, 0])
        strap_clip();
}

module cover()
{
    translate([0,0,height])
    group() 
    {        
        xyccube(length, width, wall);
        translate([0,0,-wall])
            difference()
            {
                xyccube(length - 2*wall, width - 2*wall, wall);
                xyccube(length - 4*wall, width - 4*wall, wall);
            }
    }
}

!box();
cover();