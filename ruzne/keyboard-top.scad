difference() {
    cube([25, 20, 20]);
    translate ([-4, -5, 6]) {
        cube([25, 30, 10.5]);
    }
    translate ([10, 10, 3.8]) cylinder(20, 5, 5);
    translate ([10, 10, -5]) cylinder(30, 2.7, 2.7);
}