use <load_cell_holder.scad>;

$fa = 3;
//$fn = 12;


module strap(thickness, length, width, wall)
{
    difference() {
        rounded_slab(length + 2*wall + 1, width + 2*wall, thickness, 3);
        translate([0,0,-1])
        rounded_slab(length, width, thickness + 2, 2);
    }
}

module holder_hole(pt) {
    translate([pt[0], pt[1], -10])
        rounded_slab(44, 44, 20, 14.5);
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

module sole_front(thickness, length, width) 
{
    r_right = 160;
    x_right = 20; 
    
    r_left = 200;
    x_left = -5;
    
    cell_1 = [-24,  25];
    cell_2 = [-24, -32];
    cell_3 = [ 24,   0];
    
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
    
    module rot_strap(radius, angle, xoffset) {
        $fn = 12;
        translate([0, radius, 0])
        rotate([0, 0, angle])
        translate([0, -radius, 0])
        strap(5, 21, 5, 3);
    }
    translate([x_left, -width/2, 0]) rot_strap(r_left,  11.3, 0);
    translate([x_left, -width/2, 0]) rot_strap(r_left,  -8.3, 0);
    translate([x_right, width/2, 0]) rot_strap(-r_right,  -5, 0);
    translate([x_right, width/2, 0]) rot_strap(-r_right,  20, 0);
    
    translate([length/2+1,25,0])
        rotate([0,0,90])
            strap(5, 21, 5, 3);
            
    translate([length/2+1,-25,0])
        rotate([0,0,90])
            strap(5, 21, 5, 3);
}

module sole_back(thickness, length, width)
{
    r_right = 103;
    x_right = 1; 
    
    r_left = 130;
    x_left = -4.5;
    
    cell_1 = [ 22,  25];
    cell_2 = [ 22, -25];
    cell_3 = [-20,   0];
    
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
    
    translate([-length/2-1,23,0])
        rotate([0,0,90])
            strap(5, 21, 5, 3);
            
    translate([-length/2-1,-27,0])
        rotate([0,0,90])
            strap(5, 21, 5, 3);
    
    translate([0,-width/2-1,0])
        strap(5, 21, 5, 3);
    translate([0,+width/2+1,0])
        strap(5, 21, 5, 3);    
}

module strap_adapter() 
{
    a = 7.7;
    
    strap(5, 21, 5, 3);
    translate([-10,-2*a,2.5]) 
        rotate([0,90,0])
            prism(5, 22, 22);
    translate([-2*a, -2*a, 0])
        rotate([0,0,90])
            strap(5, 21, 5, 3);    
    translate([1, -2*a-1, 0])
        rotate([0,0,45])
            strap(5, 21, 5, 3);    
}

mirror([0,-1,0]) {
    translate([-30,0,0]) sole_front(5, 95, 117);
    translate([ 80,2,0]) sole_back(5, 86, 94);

    translate([95,-76,0]) rotate([0,0,-90]) strap_adapter();
    translate([80, 64,0]) rotate([0,0,180]) strap_adapter();
}