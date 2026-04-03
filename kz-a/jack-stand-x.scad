length = 130;
width = 12;
thickness = 6.8;
bottomHoleRadius = 16.2/2;
middleHoleRadius = 22.2/2;
topHoleRadius = bottomHoleRadius;
middleStumpRadius = 7;
bottomBearingRimThickness = 3;
middleBearingRimThickness = 3;
topBearingRimThickness = bottomBearingRimThickness;
bottomBearingRimRadius = bottomHoleRadius + bottomBearingRimThickness;
middleBearingRimRadius = middleHoleRadius + middleBearingRimThickness;
topBearingRimRadius = topHoleRadius + topBearingRimThickness;
stumpHeight = thickness + 5;

fastenerNutRadius = 3.6/2;
fastenerGap = 2;
fastenerGapLength = 18;
fastenerScrewRadius = 2.6/2;

bearingFastenerHeight = 5;
bearingFastenerWidth = 5;
bottomFastenerAngle = 45;
topFastenerAngle = -135;



allHoles();
//withMiddleStump();

module withMiddleStump()
{
    difference() {
        bodyStump();
        bottomTopHoles();
    }
}

module bodyStump() {
    union() {
        body();
        translate([length/2, 0, 0]) cylinder(stumpHeight, middleStumpRadius, middleStumpRadius);
    }
}

module allHoles() {
    difference() {
        body();
        bottomTopHoles();
        middleHole();
    }
}

module middleHole() {
    translate([length/2, 0, -1]) cylinder(thickness + 2, middleHoleRadius, middleHoleRadius);
    // bottom fastener gap
    translate([length/2 - middleHoleRadius - fastenerGapLength + 1, -fastenerGap/2, -1]) cube([fastenerGapLength+1, fastenerGap, thickness + 2]);
    // bottom fastener screw hole
    translate([length/2 - middleBearingRimRadius - fastenerNutRadius, width/2 + 1, thickness/2]) rotate([90, 0, 0]) cylinder(width+2, fastenerScrewRadius, fastenerScrewRadius);
    // top fastener gap
    translate([length/2 + middleHoleRadius - 1, -fastenerGap/2, -1]) cube([fastenerGapLength+1, fastenerGap, thickness + 2]);
    // top fastener screw hole
    translate([length/2 + middleBearingRimRadius + fastenerNutRadius, width/2 + 1, thickness/2]) rotate([90, 0, 0]) cylinder(width+2, fastenerScrewRadius, fastenerScrewRadius);
}

module bottomTopHoles() {
    // bottom bearing
    translate([0, 0, -1]) cylinder(thickness + 2, bottomHoleRadius, bottomHoleRadius);
    // top bearing
    translate([length, 0, -1]) cylinder(thickness + 2, topHoleRadius, topHoleRadius);
    // bottom fastener gap
    translate([bottomHoleRadius - 1, -fastenerGap/2, -1]) cube([fastenerGapLength+1, fastenerGap, thickness + 2]);
    // bottom fastener screw hole
    translate([bottomBearingRimRadius + fastenerNutRadius, width/2 + 1, thickness/2]) rotate([90, 0, 0]) cylinder(width+2, fastenerScrewRadius, fastenerScrewRadius);
    // top fastener gap
    translate([length - topHoleRadius - fastenerGapLength + 1, -fastenerGap/2, -1]) cube([fastenerGapLength+1, fastenerGap, thickness + 2]);
    // top fastener screw hole
    translate([length - topBearingRimRadius - fastenerNutRadius, width/2 + 1, thickness/2]) rotate([90, 0, 0]) cylinder(width+2, fastenerScrewRadius, fastenerScrewRadius);
    // bottom fastener gap
    //rotate([0, 0, bottomFastenerAngle]) translate([-fastenerGap/2, 0, -1]) cube([fastenerGap, bottomBearingRimRadius + bearingFastenerHeight + 1, thickness + 2]);
    // top fastener gap
    //translate([length, 0, 0]) rotate([0, 0, topFastenerAngle]) translate([-fastenerGap/2, 0, -1]) cube([fastenerGap, bottomBearingRimRadius + bearingFastenerHeight + 1, thickness + 2]);
    //bearingFastenerScrewWidth = bearingFastenerWidth + 2;
    // bottom fastener screw
    //rotate([0, 0, bottomFastenerAngle]) translate([0, bottomBearingRimRadius + bearingFastenerHeight/2, thickness/2]) rotate([0, 90, 0]) translate([0, 0, -bearingFastenerScrewWidth/2]) cylinder(bearingFastenerScrewWidth, fastenerScrewRadius, fastenerScrewRadius);
    // top fastener screw
    //translate([length, 0, 0]) rotate([0, 0, topFastenerAngle]) translate([0, bottomBearingRimRadius + bearingFastenerHeight/2, thickness/2]) rotate([0, 90, 0]) translate([0, 0, -bearingFastenerScrewWidth/2]) cylinder(bearingFastenerScrewWidth, fastenerScrewRadius, fastenerScrewRadius);
}

module body() {
    union() {
        // stick
        translate([0, -width/2, 0]) cube([length, width, thickness]);
        // bottom rim
        cylinder(thickness, bottomBearingRimRadius, bottomBearingRimRadius);
        // middle rim
        translate([length/2, 0, 0]) cylinder(thickness, middleBearingRimRadius, middleBearingRimRadius);
        // top rim
        translate([length, 0, 0]) cylinder(thickness, topBearingRimRadius, topBearingRimRadius);
        // bottom fastener stump
        //rotate([0, 0, bottomFastenerAngle]) translate([-bearingFastenerWidth/2, 0, 0]) cube([bearingFastenerWidth, bottomBearingRimRadius + bearingFastenerHeight, thickness]);
        // top fastener stump
        //translate([length, 0, 0]) rotate([0, 0, topFastenerAngle]) translate([-bearingFastenerWidth/2, 0, 0]) cube([bearingFastenerWidth, bottomBearingRimRadius + bearingFastenerHeight, thickness]);
        
    }
}

