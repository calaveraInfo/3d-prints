cordGap = 0.6;
cordGuard = 2;
planeWidth = 20;
planeHeight = 25;
nutHeight = 14;
nutSpace = 7;
nutRadius = 8.4/2;
nutBlockThickness = 0.6;
width = 58;
height = 49;
border = 8;
thickness = 2;
outerWidth = width+2*border;
outerHeight = height+2*border;
screwAreaThickness = 1.2;
screwWidth = 3.6/2;
screwHeadWidth = 6/2;
stumpWidth = nutHeight;
plateClearance = 12;
stumpHeight = thickness + plateClearance + planeHeight;
stumpDepth = planeWidth+2*cordGap+2*cordGuard;
stumpOffset = 10;
pinRadius = 3.6/2;
pinOffset = 15/2;
holderScrewRadius = 7.4/2;
stumpY = 47;


difference() {
    union() {
        // basic plate
        cube([outerWidth, outerHeight, thickness]);
        // stump
        translate([stumpY, outerHeight/2, 0]) translate([0, -stumpDepth/2, 0]) cube([stumpWidth, stumpDepth, stumpHeight]);
    }
    // screw holes and screa head areas
    // 1
    translate([border, border, -1]) cylinder(thickness+2, screwWidth, screwWidth);
    translate([border, border, screwAreaThickness]) cylinder(thickness+2, screwHeadWidth, screwHeadWidth);
    // 2
    translate([outerWidth-border, border, -1]) cylinder(thickness+2, screwWidth, screwWidth);
    translate([outerWidth-border, border, screwAreaThickness]) cylinder(thickness+2, screwHeadWidth, screwHeadWidth);
    // 3
    translate([border, outerHeight-border, -1]) cylinder(thickness+2, screwWidth, screwWidth);
    translate([border, outerHeight-border, screwAreaThickness]) cylinder(thickness+2, screwHeadWidth, screwHeadWidth);
    // 4
    translate([outerWidth-border, outerHeight-border, -1]) cylinder(thickness+2, screwWidth, screwWidth);
    translate([outerWidth-border, outerHeight-border, screwAreaThickness]) cylinder(thickness+2, screwHeadWidth, screwHeadWidth);

    // fixation holes
    translate([0, outerHeight/2, thickness + plateClearance + planeHeight/2]) rotate([0, 90, 0]) {
        // nut hole
        cylinder(outerWidth, nutRadius, nutRadius);
        // left pin
        translate([-pinOffset, 0, 0]) cylinder(outerWidth, pinRadius, pinRadius);
        // right pin
        translate([pinOffset, 0, 0]) cylinder(outerWidth, pinRadius, pinRadius);
    }
    
    // right cord gap
    translate([0, outerHeight/2 - stumpDepth/2 + cordGuard, thickness + 1]) cube([outerWidth, cordGap, stumpHeight - thickness - 4]);
    // left cord gap
    translate([0, outerHeight/2 + stumpDepth/2 - cordGuard - cordGap, thickness + 1]) cube([outerWidth, cordGap, stumpHeight - thickness - 4]);
}