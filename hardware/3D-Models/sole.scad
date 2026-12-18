use <load_cell_holder.scad>;

$fa = 3;
//$fn = 12;

module sole_front(thickness, length, width) 
{
    r_right = 160;
    x_right = 20; 
    
    r_left = 200;
    x_left = -5;    
    
    cell_1 = [-24,  25];
    cell_2 = [-24, -32];
    cell_3 = [ 24,   0];
    
    module holder_hole(pt) {
        translate([pt[0], pt[1], -10])
            rounded_slab(44, 44, 20, 14.5);
    }
    
    difference() {
        union() {    
            intersection() {
                translate([x_right,-r_right + width/2,0])
                    cylinder(h=thickness, r=r_right);
                translate([0,width/4,thickness/2])
                    cube([length, width/2, thickness], center=true);
            }
                
            intersection() {
                translate([x_left,r_left - width/2,0])
                    cylinder(h=thickness, r=r_left);
                translate([0,-width/4,thickness/2])
                    cube([length, width/2, thickness], center=true);
            }    
        };
        holder_hole(cell_1);
        holder_hole(cell_2);
        holder_hole(cell_3);
    }
    
    translate([cell_1[0], cell_1[1], 0]) 
        load_cell_holder();
    translate([cell_2[0], cell_2[1], 0]) 
        load_cell_holder();
    translate([cell_3[0], cell_3[1], 0]) 
        load_cell_holder();
    
    module strap(radius, angle, xoffset) {
        $fn = 12;
        translate([0, radius, 0])
        rotate([0, 0, angle])
        translate([0, -radius, 0])
        difference() {
            rounded_slab(28, 11, 5, 3);
            translate([0,0,-1])
            rounded_slab(21, 5, 7, 2);
        }
    }
    translate([x_left, -width/2, 0]) strap(r_left,  11.3, 0);
    translate([x_left, -width/2, 0]) strap(r_left,  -8.3, 0);
    translate([x_right, width/2, 0]) strap(-r_right,  -5, 0);
    translate([x_right, width/2, 0]) strap(-r_right,   20, 0);
    
    translate([length/2+1,25,0])
        rotate([0,0,90])
            difference() {
                rounded_slab(28, 11, 5, 3);
                translate([0,0,-1])
                rounded_slab(21, 5, 7, 2);
            }
            
    translate([length/2+1,-25,0])
        rotate([0,0,90])
            difference() {
                rounded_slab(28, 11, 5, 3);
                translate([0,0,-1])
                rounded_slab(21, 5, 7, 2);
            }
}

module sole_back()
{
        
}

sole_front(5, 95, 117);
//sole_back();
