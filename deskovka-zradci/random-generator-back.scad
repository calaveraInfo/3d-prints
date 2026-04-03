innerHeight = 120;
innerWidth = 90;
wallThickness = 2;
fullThickness = 8;
trayHeight = 20;
maxRandom = 6;
trayWidth = innerWidth/maxRandom;
stumpRadius = 2;
stumpDistance = 15;
trayThickness = 7;
trayHollow = 3;

skewDistance = innerWidth/3;
screenHeight = 8;
ballRadius = 7/2;
inletHeight = trayHeight + innerHeight - 24;
inletAngle = 20;
inletHoleLength = 6;
gutterWidth = 10;
gutterHeight = 5;


difference() {
    union()
    {
        cube([innerWidth+wallThickness*2, innerHeight + trayHeight+screenHeight, wallThickness]);
        blockMargin = 5;
        blockWidth = skewDistance + 2*ballRadius + blockMargin*2;
        translate([innerWidth/2 - 1, inletHeight-ballRadius-1, gutterWidth]) rotate([-inletAngle, 90, 0]) cube([gutterWidth, gutterHeight, skewDistance/2 + 5.5]);
        translate([innerWidth/2 + skewDistance + ballRadius + 1, inletHeight-ballRadius-1, 0]) rotate([-inletAngle, -90, 0]) cube([gutterWidth, gutterHeight, skewDistance/2 + 5.5]);
        //translate([innerWidth/2 + wallThickness - blockMargin - ballRadius, inletHeight - ballRadius, 0])
            //cube([blockWidth, 20, inletHoleLength]);
        Stojan();
    }
    
    translate([innerWidth/2 + wallThickness, inletHeight + 2, inletHoleLength-1]) rotate([-inletAngle, 90, 0]) cylinder(skewDistance/2+2, ballRadius, ballRadius);
    translate([innerWidth/2 + wallThickness + skewDistance, inletHeight + 2, inletHoleLength-1]) rotate([-inletAngle, -90, 0]) cylinder(skewDistance/2+2, ballRadius, ballRadius);
    
    translate([innerWidth/2 + wallThickness, inletHeight, -1]) rotate([-inletAngle, 0, 0]) {
        InletHole();
        translate([skewDistance, 0, 0]) InletHole();
    }
    
    
    
}

module Stojan()
{
        union() {
            translate([0, 0, 2]) rotate([-15, 0, 0]) cube([10, 5, 40]);
            translate([innerWidth+2*wallThickness-10, 0, 2]) rotate([-15, 0, 0]) cube([10, 5, 40]);
        }
}

module InletHole() {
    union() {
        cylinder(inletHoleLength, ballRadius, ballRadius);
        translate([0, 0, inletHoleLength]) sphere(ballRadius);
    }
}