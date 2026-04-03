plateThickness = 4.5;
screwHoleRadius = 6/2;
screwHeadRadius = 10/2;
plateWidth = 30;
plateHeight = 20;
nutLength = 10;
angle = 15;
overhang = 15;
pinRadius = 3.4/2;
pinOffset = 15/2;
nutRadius = 8.2/2;

fullHeight = plateHeight + overhang;
fullLength = plateWidth + screwHeadRadius*2*2;
plateCenterX = fullLength/2;
plateCenterY = plateHeight/2;
screwY = plateHeight/2 + overhang;

difference()
{
    union()
    {
        translate([0, 0, -1]) cube([fullLength, fullHeight, plateThickness+1]);
        translate([plateCenterX-plateWidth/2, plateHeight/2, 0])
            rotate([-angle, 0, 0])
                translate([0, -plateHeight/2, 0])
                    cube([plateWidth, fullHeight, nutLength]);
    }
    // left hole
    translate([screwHeadRadius, screwY, -1]) cylinder(plateThickness + 2, screwHoleRadius, screwHoleRadius);
    // right hole
    translate([fullLength - screwHeadRadius, screwY, -1]) cylinder(plateThickness + 2, screwHoleRadius, screwHoleRadius);
    
    translate([plateCenterX, plateHeight/2, 0])
        rotate([-angle, 0, 0])
        {
            // nut hole
            translate([0, 0, -1]) cylinder(nutLength + 5, nutRadius, nutRadius);
            // left pin hole
            translate([-pinOffset, 0, -1]) cylinder(nutLength + 5, pinRadius, pinRadius);
            // right pin hole
            translate([pinOffset, 0, -1]) cylinder(nutLength + 5, pinRadius, pinRadius);
        }
    
    // flat bottom
    translate([-1, -1, -10]) cube([fullLength+2, fullHeight+2, 10]);
    // flat top
    translate([0, fullHeight-0.12, -1]) cube([fullLength+2, 10, nutLength]);
    translate([-1, 3.5-10, -1]) cube([fullLength+2, 10, nutLength+10]);
}