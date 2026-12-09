module rounded_slab(width_x, width_y, height, radius) 
{
    length_x = width_x - 2 * radius;
    length_y = width_y - 2 * radius;
    corner_x = width_x / 2 - radius;
    corner_y = width_y / 2 - radius;
    
    translate([0, 0, height / 2])
        union() {
            cube([width_x, length_y, height], center = true);
            cube([length_x, width_y, height], center = true);
            translate([corner_x, corner_y, 0])
                cylinder(h=height, r=radius, center = true);
            translate([-corner_x, corner_y, 0])
                cylinder(h=height, r=radius, center = true);
            translate([-corner_x, -corner_y, 0])
                cylinder(h=height, r=radius, center = true);
            translate([corner_x, -corner_y, 0])
                cylinder(h=height, r=radius, center = true);
        }
}

module load_cell_holder() 
{    
    epsilon = 0.0003;    // prevent z-fighting
    
    difference() {
        // base block
        translate([0, 0, height / 2])
            rounded_slab(44, 44, 5, 14);
        
        // load cell body
        translate([0, 0, 2.8 + epsilon])
            rounded_slab(34, 34, 2.2, 9);
        
        // load cell travel
        translate([0, 0, -epsilon])
            rounded_slab(28, 28, 2.8 + 3 * epsilon, 6);
        
        translate([21.5 + epsilon, 0, 2.5])
            cube([1, 3, 5 + epsilon], center = true);
    }
}

load_cell_holder();
