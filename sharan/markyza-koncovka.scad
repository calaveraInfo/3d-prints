width = 150;
outerDepth = 30;
holderHeight = 15;
screenThickness = 3.4;
nevim = 5;
rodHoleLength = outerDepth;
rodRadius = 5/2;
midleGapWidth = 90;

holeCenterHeight = holderHeight;
rodCubeHeight = holeCenterHeight - holderHeight + rodRadius + 2;
rodCubeWidth = rodRadius*2 + 4;

difference() {
    union() {
        cube([width, outerDepth, holderHeight]);
        translate([width/2 - rodCubeWidth/2, 0, holderHeight]) cube([rodCubeWidth, rodHoleLength, rodCubeHeight]);
    }
    translate([-1, nevim, holderHeight/2-screenThickness/2]) cube([width+2, outerDepth, screenThickness]);
    translate([width/2, -1, holeCenterHeight]) rotate([-90, 0, 0]) cylinder(outerDepth + 2, rodRadius, rodRadius);
    translate([width/2 - midleGapWidth/2, nevim, -screenThickness/2+1]) cube([midleGapWidth, outerDepth, holderHeight/2]);
}