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

legWidth = 8;
legLength = 35;
legHeight = 25;
skewDistance = stumpDistanceX*2;
standAngle = 12;
outerWidth = innerWidth + 2*wallThickness;
ballRadius = 7/2;
inletHoleLength = 7;
inletHoleOvershoot = 5;
inletAngle = 20;
racewayCompensationAngle = 7;
racewayLength = skewDistance/2 + 7;
screenHeight = 8;
stumpRowNumberHole = 11;
inletHeight = trayHeight + firstLineOffset + stumpRowNumberHole*stumpDistanceY;
blockHeight = 10;


difference() {
    union()
    {
        cube([innerWidth+wallThickness*2, innerHeight + trayHeight+screenHeight, wallThickness]);
        cube([legWidth, legHeight, legLength]);
        translate([outerWidth - legWidth, 0, 0]) cube([legWidth, legHeight, legLength]);
        translate([outerWidth/2, inletHeight-ballRadius-1, 0]) RacewayBlock();
        translate([outerWidth/2 + skewDistance, inletHeight-ballRadius-1, 0]) mirror([1, 0, 0]) RacewayBlock();
        translate([outerWidth/2-ballRadius-2, inletHeight-2, 0]) cube([skewDistance + 2*ballRadius+4, blockHeight, inletHoleLength]);
    }
    rotate([-standAngle, 0, 0]) translate([-1, -legHeight, 0]) cube([outerWidth+2, legHeight, legLength+10]);
    translate([outerWidth/2, inletHeight, 0]) Raceway();
    translate([outerWidth/2 + skewDistance, inletHeight, 0]) mirror([1, 0, 0]) Raceway();
    
}
module RacewayBlock()
{
    blockY = inletHoleLength + ballRadius;
    rotate([-inletAngle, 0, 0]) rotate([0, -racewayCompensationAngle, inletAngle]) translate([-ballRadius, -1, wallThickness]) cube([racewayLength, ballRadius+1, blockY]);
}

module Raceway()
{
    rotate([-inletAngle, 0, 0]) {
        translate([0, 0, -inletHoleOvershoot]) cylinder(inletHoleLength+inletHoleOvershoot, ballRadius, ballRadius);
        translate([0, 0, inletHoleLength]) sphere(ballRadius);
        translate([0, 0, inletHoleLength]) rotate([0, 90-racewayCompensationAngle, inletAngle]) cylinder(racewayLength+1, ballRadius, ballRadius);
        }
}