innerHeight = 120;
innerWidth = 96;
wallThickness = 1.8;
fullThickness = 8;
trayHeight = 18;
maxRandom = 6;
trayWidth = innerWidth/maxRandom;
stumpRadius = 1.8;
stumpDistanceX = 16;
stumpDistanceY = 8;
trayThickness = 7;
trayHollow = 5;
firstLineOffset = 6;

union() {
    translate([-wallThickness, -trayHeight, 0]) cube([wallThickness, innerHeight + trayHeight, fullThickness]);
    cube([innerWidth, innerHeight, wallThickness]);
    translate([innerWidth, -trayHeight, 0]) cube([wallThickness, innerHeight + trayHeight, fullThickness]);
}

for (i = [1:maxRandom-1]) {
    translate([trayWidth*i-wallThickness/2, -trayHeight, 0]) Divider();
}

for (i = [0:(innerWidth/stumpDistanceX)]) {
    for (j = [1:(innerHeight/(stumpDistanceY*2) - 1)]) {
        translate([i*stumpDistanceX, j*stumpDistanceY*2 + firstLineOffset, 0]) cylinder(fullThickness, stumpRadius, stumpRadius);
    }
}
for (i = [1:(innerWidth/stumpDistanceX)]) {
    for (j = [1:(innerHeight/(stumpDistanceY*2))]) {
        translate([i*stumpDistanceX - stumpDistanceX/2, j*stumpDistanceY*2 - stumpDistanceY + firstLineOffset, 0]) cylinder(fullThickness, stumpRadius, stumpRadius);
    }
}

translate([0, -trayHeight, fullThickness]) rotate([0, 90, 0])
linear_extrude (height = innerWidth, center = false) {
    polygon([
        [0, 0], 
        [fullThickness, 0], 
        [fullThickness, trayThickness], 
        [2.2*fullThickness/3, trayThickness-trayHollow],
        [0.8*fullThickness/3, trayThickness-trayHollow],
        [0, trayThickness]
    ]);
}

module Divider() {
cube([wallThickness, trayHeight+4, fullThickness]);
}