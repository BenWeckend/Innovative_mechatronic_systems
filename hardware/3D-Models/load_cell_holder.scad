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

module prism(l, w, h) 
{
    translate([-l/2, -w/2, 0])
    polyhedron(// pt      0        1        2        3        4        5
               points=[[0,0,0], [0,w,h], [l,w,h], [l,0,0], [0,w,0], [l,w,0]],
               // top sloping face (A)
               faces=[[0,1,2,3],
               // vertical rectangular face (B)
               [2,1,4,5],
               // bottom face (C)
               [0,3,5,4],
               // rear triangular face (D)
               [0,4,1],
               // front triangular face (E)
               [3,2,5]]
    );
}

module load_cell_holder() 
{    
    epsilon = 0.0003;    // prevent z-fighting
    //epsilon = 0.00001;
    
    holder_width = 44;
    holder_height = 5;
    cell_width = 33.96;    // 34
    cell_height = 2.2;
    cell_rim = 3;
    cell_radius = 9.5;
    
    travel_width = cell_width - 2 * cell_rim;
    holder_radius = cell_radius + (holder_width - cell_width) / 2;
    travel_radius = cell_radius + (travel_width - cell_width) / 2;
    
    module clamp() {
        // vertical
        translate([0, cell_width / 2 + 0.5, holder_height / 2 + 0.5])
            cube([10, 0.8, holder_height - 1 + epsilon], center = true);
        
        // top
        translate([0, cell_width / 2 + 0.52, holder_height + 0.82])
            rotate([-20, 0, 0]) {
                cube([10, 1.56, 2], center = true);
                //translate([0,-0.9,-1]) prism(10, 0.3, 2);
            }
        
        // brace
        translate([0, cell_width / 2 + 1, 1.2])
            rotate([30, 0, 0])
                cube([10, 0.5, 1.3], center = true);
    }
    
    union() {        
        difference() {
            // base block
            translate([0, 0, height / 2])
                rounded_slab(holder_width, holder_width, holder_height, holder_radius);
            
            // load cell body
            translate([0, 0, holder_height - cell_height])
                rounded_slab(cell_width, cell_width, holder_height, cell_radius);
            
            // load cell travel
            translate([0, 0, -holder_height - cell_height + epsilon])
                rounded_slab(travel_width, travel_width, 2 * holder_height + epsilon, travel_radius);
            
            // cable channel
            translate([21.5 + epsilon, 0, holder_height / 2])
                cube([1, 3, holder_height + epsilon], center = true);
            
            // clamps
            translate([0, -cell_width / 2 - 0.5, holder_height / 2 + 0.5])
                cube([12, 2.4 + epsilon, holder_height - 1 + epsilon], center = true);
            translate([0, cell_width / 2 + 0.5, holder_height / 2 + 0.5])
                cube([12, 2.4 + epsilon, holder_height - 1 + epsilon], center = true);
        };
        clamp();
        mirror([0, -1, 0]) clamp();
    }
}

load_cell_holder();
