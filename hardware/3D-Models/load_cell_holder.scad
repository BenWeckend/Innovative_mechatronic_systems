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
    //epsilon = 0.0003;    // prevent z-fighting
    epsilon = 0.00001;
    
    holder_width = 44;
    holder_height = 5;
    cell_width = 34;
    cell_height = 2.2;
    cell_rim = 3;
    cell_radius = 9.5;
    
    travel_width = cell_width - 2 * cell_rim;
    holder_radius = cell_radius + (holder_width - cell_width) / 2;
    travel_radius = cell_radius + (travel_width - cell_width) / 2;
    
    union() {        
        difference() {
            // base block
            translate([0, 0, height / 2])
                rounded_slab(holder_width, holder_width, holder_height, holder_radius);
            
            // load cell body
            translate([0, 0, 2.8 + epsilon])
                rounded_slab(cell_width, cell_width, cell_height, cell_radius);
            
            // load cell travel
            translate([0, 0, -epsilon])
                rounded_slab(travel_width, travel_width, holder_height - cell_height + 3 * epsilon, travel_radius);
            
            // cable channel
            translate([21.5 + epsilon, 0, holder_height / 2])
                cube([1, 3, holder_height + epsilon], center = true);
            
            // clamps
            translate([0, -cell_width / 2 - 1, holder_height - cell_height / 2])
                cube([8, 2 + epsilon, cell_height + epsilon], center = true);
            translate([0, cell_width / 2 + 1, holder_height - cell_height / 2])
                cube([8, 2 + epsilon, cell_height + epsilon], center = true);
        };
        translate([0, -cell_width / 2 - 0.5, holder_height - cell_height / 2])
            cube([6, 1, cell_height + epsilon], center = true);
        translate([0, cell_width / 2 + 0.5, holder_height - cell_height / 2])
            cube([6, 1, cell_height + epsilon], center = true);
        translate([0, -cell_width / 2 - 0.5, holder_height + 0.81])
            rotate([20, 0, 0])
                cube([6, 1.7, 2], center = true);
        translate([0, cell_width / 2 + 0.5, holder_height + 0.81])
            rotate([-20, 0, 0])
                cube([6, 1.7, 2], center = true);
        translate([0, -cell_width / 2 - 1, holder_height -2])
            rotate([-30, 0, 0])
                cube([6, 0.5, 2], center = true);
        translate([0, +cell_width / 2 + 1, holder_height -2])
            rotate([30, 0, 0])
                cube([6, 0.5, 2], center = true);
    }
}

load_cell_holder();
