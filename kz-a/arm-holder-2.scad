plateThickness = 5;
screwHoleRadius = 6/2;
screwHeadRadius = 10/2;
plateWidth = 30;
plateHeight = 20;
nutLength = 12;
angle = 10;
overhang = 3;
pinRadius = 3.4/2;
pinOffset = 15/2;
nutRadius = 8.2/2;

fullHeight = plateHeight + overhang;
fullLength = plateWidth + screwHeadRadius*2*2;
plateCenterX = fullLength/2;
plateCenterY = plateHeight/2 + overhang;
screwY = plateHeight/2 + overhang;

difference() {
    union() {
        // v-profile left pad
        difference()
        {
            translate([0, 0, -1]) cube([fullLength, fullHeight, plateThickness+1]);
            translate([screwHeadRadius, screwY, -1]) cylinder(plateThickness + 2, screwHoleRadius, screwHoleRadius);
            translate([fullLength - screwHeadRadius, screwY, -1]) cylinder(plateThickness + 2, screwHoleRadius, screwHoleRadius);
        }
        // arm block
        rotate([-angle, 0, 0]) translate([plateCenterX-plateWidth/2, 0, 0]) cube([plateWidth, fullHeight, nutLength]);
    }
    translate([-1, -1, -10]) cube([fullLength+2, fullHeight+2, 10]);
    
    //rotate([-angle, 0, 0]) translate([0, 0, -1]) cylinder(nutLength + 5, nutRadius, nutRadius);
}

/*
difference()
{
    union()
    {
        //cube([fullLength, fullHeight, plateThickness]);
        translate([plateCenterX-plateWidth/2, plateHeight, 0]) rotate([-angle, 0, 0]) translate([0, -plateHeight, 0]) cube([plateWidth, plateHeight, nutLength]);
    }
    // left hole
    //translate([screwHeadRadius, plateCenterY, -1]) cylinder(plateThickness + 2, screwHoleRadius, screwHoleRadius);
    // right hole
    //translate([fullLength - screwHeadRadius, plateCenterY, -1]) cylinder(plateThickness + 2, screwHoleRadius, screwHoleRadius);
    
    // nut hole
    translate([plateCenterX, plateHeight/2, 0]) rotate([-angle, 0, 0]) translate([0, 0, -1]) cylinder(nutLength + 5, nutRadius, nutRadius);
    // left pin hole
    translate([plateCenterX-pinOffset, plateHeight/2, 0]) rotate([-angle, 0, 0]) translate([0, 0, -1]) cylinder(nutLength + 5, pinRadius, pinRadius);
    // right pin hole
    translate([plateCenterX+pinOffset, plateHeight/2, 0]) rotate([-angle, 0, 0]) translate([0, 0, -1]) cylinder(nutLength + 5, pinRadius, pinRadius);
}
*/
