width = 11;
stickDia = 5.1;
stickAngle = 5;
hexaSlotStartX = 30.6;
hexaWidth = 8;
screwDia = 4.4;
screwX = 34;
hexaBlockStartX = 26.5;
hexaBlockHeight = 7;
shapeBottomEndX = 28;
shapeBottomY = -13;
shapeThickness = 4;
hexaBlockWidth = hexaWidth + 2*4;
hexaBlockTopY = -6;
shapeStartX=-15;
hexaSlotY = -10;
hexaSlotHeight = 7;

difference() {
    union() {
        difference() {
            linear_extrude(width) {
                polygon(points = [[0,0], [-7, 0], [-5, 3.5], [-3, 6], [0, 9], [7, 14], [14, 16.5], [20, 17.7], [24, 18], [31, 17.8],
                [31, 15.5], [38, 15.5],// zoubek nahore
                [38, 21], [30, 21], [24, 22], [6, 18], [-5, 10], [-12, 0], //[-12, -4],
                [shapeStartX, shapeBottomY], //vykus
                [-7, shapeBottomY], [shapeBottomEndX, shapeBottomY],
                [shapeBottomEndX, shapeBottomY+shapeThickness], [-2, shapeBottomY+shapeThickness]]);
            }
        }
        // hexa blok
        translate([hexaBlockStartX, hexaBlockTopY-hexaBlockHeight, 0]) cube([hexaBlockWidth, hexaBlockHeight, width]);
        translate([hexaBlockStartX, hexaBlockTopY-hexaBlockHeight-3, 0]) cube([hexaBlockWidth, 4, width/2-(hexaWidth/2)]);
        // drzak zavitove tyce
        translate([-15, -23, 0]) cube([44, 10, width]);
        translate([-15, -24, 0]) cube([34, 3, width]);
        translate([-15, -26, 0]) cube([24, 3, width]);
        translate([-15, -27.5, 0]) cube([15, 3, width]);
        translate([-15, -29, 0]) cube([9, 3, width]);
    }
    // zavitova tyc
    translate([-20, -22, width/2]) rotate([-stickAngle, 90, 0]) cylinder(55, stickDia/2+0.2, stickDia/2+0.2);
    // sroub
    rotate([-90, 0, 0]) translate([screwX, -width/2, -15]) cylinder(40, screwDia/2, screwDia/2);
    // hlava sroubu
    translate([hexaSlotStartX, hexaSlotY-hexaSlotHeight, width/2-(hexaWidth/2)]) cube([hexaWidth-1, hexaSlotHeight, width]);
    // naklon sroubu
    translate([screwX-screwDia/2, hexaBlockTopY-hexaBlockHeight+1, -0.1]) cube([screwDia, hexaBlockHeight+1, width/2]);
    
}