
legX = 17;
legY = 9;
legZ = 19;
armX = 21;
armY = 9;
armZ = 14;
fullArmX = legX + armX;
fullLegY = legY + armY;
holeZ = 11;
holeRadius = 6.2/2;
railDepth = 6;
railWidth = 6.3;


//mirror([1, 0, 0])
difference() {
    union() {
        // leg
        cube([legX, fullLegY, legZ]);
        // arm
        translate([legX, legY, legZ-armZ]) cube([armX, armY, armZ]);
        // rail
        profileSide = 20;
        translate([profileSide/2-railWidth/2, 0, legZ]) cube([railWidth, fullLegY, railDepth]);
        
    }
    translate([legX/2, -1, legZ-holeZ]) rotate([-90, 0, 0]) cylinder(fullLegY+2, holeRadius, holeRadius);
    translate([fullArmX+1, legY, legZ-armZ+1]) rotate([0, -90, 0]) linear_extrude(armX+0.99) polygon([[0, -1],[armZ, -1], [armZ, 1], [1, 1], [0, 0]]);
    
}