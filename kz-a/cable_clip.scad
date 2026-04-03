/*[ Attributes ]*/
resolution = 100; //[10, 20, 30, 50, 100]
$fn = resolution;

// Cable diameter
cd = 3;

// Clip height
ch = 10;

// Surface finish
finish = "grooves"; //["grooves", "smooth"]

module ring_segment(od, id, th, sa, ea) {
    rotate([0, 0, sa])
    rotate_extrude(angle=(ea-sa))
    translate([id/2, 0, 0])
    square([(od-id)/2, th]);
}

module inner(sa, ea) {
    translate([0, 0, -1])
    cylinder(h=(ch+2), d=cd);
    
    difference() {
        ring_segment((cd+5), (cd-0.5), ch, sa, ea);
        
        hull() {
            translate([0, 0, 0.5])
            rotate([0, 90, ea])
            cylinder(h=(cd+5), d=1);
            
            translate([0, 0, (ch-0.5)])
            rotate([0, 90, ea])
            cylinder(h=(cd+5), d=1);
        }
        
        hull() {
            translate([0, 0, 0.5])
            rotate([0, 90, sa])
            cylinder(h=(cd+5), d=1);
            
            translate([0, 0, (ch-0.5)])
            rotate([0, 90, sa])
            cylinder(h=(cd+5), d=1);
        }

    }
}

difference() {
    // Main body
    union() {
        translate([0, -((cd/2)+1), 0])
        cylinder(h=ch, d=(cd+4));

        translate([0, ((cd/2)+1), 0])
        cylinder(h=ch, d=(cd+4));
        
        translate([-((cd+4)/2), -((cd+4)/2), 0])
        cube([(cd+4), (cd+4), ch]);
    }
    
    // Cable recesses
    translate([0, -((cd/2)+1), 0])
    inner(10, -80);
    
    translate([0, ((cd/2)+1), 0])
    inner(-10, 80);

    if (finish == "grooves") {
        // Curved exterior grooves
        translate([0, ((cd/2)+1), 0])
        for (i=[0:5]) {
            rotate(90+(i*(90/5)))
            translate([(((cd+4)/2)-0.5), -0.5, -1])
            cube([1, 0.7, (ch+2)]);
        }

        translate([0, -((cd/2)+1), 0])
        for (i=[0:5]) {
            rotate(-90-(i*(90/5)))
            translate([(((cd+4)/2)-0.5), -0.5, -1])
            cube([1, 0.7, (ch+2)]);
        }

        // Front and back exterior grooves
        for (i=[0:4]) {
            translate([-(((cd+4)/2)+0.5), 2.65-(i*2), 0])
            cube([1, 0.8, (ch+2)]);
        }

        for (i=[0:4]) {
            translate([(((cd+4)/2)-0.5), 2.65-(i*2), 0])
            cube([1, 0.8, (ch+2)]);
        }
    }
}

