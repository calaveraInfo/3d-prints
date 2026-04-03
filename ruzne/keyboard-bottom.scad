


difference() {
    cube([144, 20, 20]);
    translate([3, 0, 2]) rotate(a = [0, 90, 0]) rotate(a = [0, 0, 90])  {
      linear_extrude(138) {
        polygon(points = [[4, 0], [14, 0], [17, 28], [0, 28]]);
      }
    }
    translate([30, -4, 10]) rotate([-90, 0, 0]) {
      cylinder(20, 5, 5);
    }
    translate([30, 0, 10]) rotate([-90, 0, 0]) {
      cylinder(30, 2.7, 2.7);
    }
    translate([114, -4, 10]) rotate([-90, 0, 0]) {
      cylinder(20, 5, 5);
    }
    translate([114, 0, 10]) rotate([-90, 0, 0]) {
      cylinder(30, 2.7, 2.7);
    }
}