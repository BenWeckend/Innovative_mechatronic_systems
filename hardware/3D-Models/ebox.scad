eps = 0.0003;

$fa = 3;
$fn = 24;


module xyccube(x, y, z) 
{
    translate([-x/2, -y/2, 0]) cube([x, y, z]);
}



width = 50;
length = 92;
height = 20;
wall = 1;
strap = 22;
strap_gap = length/2 - strap/2 - wall - 1;
nano_height = 13;
nano_x = 22.7;
hole_x = -2.1;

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
    // body
    buffer = 0.5;
    xyccube(44 + buffer, 18 + buffer, 2+eps);
    translate([3, 0, -1.3+eps])
        xyccube(38+buffer, 13, 1.3);
    translate([3, 0,  2])
        xyccube(38+buffer, 13, 1);
    
    // usb c
    translate([21, 0, 2])
        xyccube(10,7,4);
    translate([16, 3.5,4])
        rotate([0,90,0])
            cylinder(h=10, r=2);
    translate([16,-3.5,4])
        rotate([0,90,0])
            cylinder(h=10, r=2);
}

module box()
{
    // outer wall
    difference()
    {
        xyccube(length, width, height);
        translate([0,0,wall + eps])
            xyccube(length - 2*wall, width - 2*wall, height - wall);
        translate([nano_x,0,nano_height])
            nano();
        
        // load cell cable openings
        translate([ strap_gap, width/2-wall/2, wall])
            xyccube(10, wall + 2*eps, height-wall+eps);
        translate([-strap_gap, width/2-wall/2, wall])
            xyccube(10, wall + 2*eps, height-wall+eps);
    }
    
    // nano
    difference()
    {
        union()
        {
            translate([nano_x-20, 0, nano_height-3])
                xyccube(6, width, 5);
            translate([nano_x+20+eps, 0, nano_height-3])
                xyccube(6, width, 5);
        }
        translate([nano_x,0,nano_height])
            nano();
    }
    
    // screw
    translate([hole_x,0,0])
    difference()
    {
        cylinder(h=height, r=2.5);
        translate([0,0,height-5+eps])
            cylinder(h=5, r=1.6);
        translate([0,0,wall])
            cylinder(h=height, r=1.1);
    }
    
    // straps
    translate([ strap_gap, 0, 0])
        strap_clip();
    translate([-strap_gap, 0, 0])
        strap_clip();
}

module cover()
{
    buffer = 0.4;
    translate([0,0,height])
    {        
        difference()
        {
            xyccube(length, width, wall);
            translate([hole_x,0,-eps])
                cylinder(h=wall+2*eps, r=1.1);
        }
        translate([0,0,-wall])
            difference()
            {
                xyccube(length - 2*wall-buffer, width - 2*wall-buffer, wall);
                translate([0,0,-eps])
                xyccube(length - 4*wall, width - 4*wall, wall+2*eps);
            }
    }
    
    // nano clamp
    translate([nano_x-19, 0, nano_height+2])
        xyccube(4, 9, height - nano_height - 2);
    translate([nano_x+20,  9, nano_height+2])
        xyccube(4, 3, height - nano_height - 2);
    translate([nano_x+20, -9, nano_height+2])
        xyccube(4, 3, height - nano_height - 2);
    
    // load cell cable openings
    translate([ strap_gap, width/2-wall/2, wall+3])
        xyccube(10-buffer, wall + 2*eps, height-wall+eps-3);
    translate([-strap_gap, width/2-wall/2, wall+3])
        xyccube(10-buffer, wall + 2*eps, height-wall+eps-3);
}

//nano();
//box();
cover();

// cutaway view
/*
difference() {
    group() {                
        box();
        translate([0,0,0]) cover();
        translate([nano_x,0,nano_height]) nano();
    }
    translate([-50,0,-10])
    cube([100, 50, 50]);
}
*/