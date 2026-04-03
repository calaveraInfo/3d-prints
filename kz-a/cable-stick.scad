
stickWidth = 5;
innerRadius = 6;
outerRadius = 8;
length = 180;
prolongation = outerRadius*2;
thickness = outerRadius-innerRadius;

union() {
translate([prolongation-(outerRadius-innerRadius), -stickWidth/2, 0]) cube([length, stickWidth, stickWidth]);

resize([prolongation, outerRadius*2, stickWidth]) difference() {
cylinder(stickWidth, outerRadius, outerRadius);
translate([0, 0, -1]) cylinder(stickWidth+2, innerRadius, innerRadius);
translate([-outerRadius*2, -outerRadius, -1]) cube([outerRadius*2, outerRadius*2, stickWidth+2]);
}

translate([2*(prolongation-thickness)+length, 0, 0]) resize([prolongation, outerRadius*2, stickWidth]) difference() {
cylinder(stickWidth, outerRadius, outerRadius);
translate([0, 0, -1]) cylinder(stickWidth+2, innerRadius, innerRadius);
translate([0, -outerRadius, -1]) cube([outerRadius*2, outerRadius*2, stickWidth+2]);
}
}