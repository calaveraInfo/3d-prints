outerWidth = 18;
outerHeight = 30;
outerDepth = 19.5;
screwsWidth = 6.6;
boardHeight = 5;
bottomThickness = 2.5;
frontThickness = 3.3;
boxWidth = 13.4;
boxHeight = 14.4;
boxDepth = 16.7;
tailLength = 16;
fixScrewYPosition = 8;
holdingScrewRadius = 2.6;
holdingScrewOffset = 4;


union() {
    difference() {
        union() {
            // hlavni telo
            cube([outerWidth, outerDepth, outerHeight]);
            // ocasek
            cube([outerWidth, outerDepth + tailLength, bottomThickness + boardHeight]);
        }
        // pruchod pro sroubky
        translate([(outerWidth-screwsWidth)/2, frontThickness,bottomThickness + boardHeight]) cube([screwsWidth, outerDepth + 10, boxHeight + 1]);
        // usb box
        translate([(outerWidth - boxWidth)/2, -0.1, bottomThickness + boardHeight]) cube([boxWidth, boxDepth+0.1, boxHeight]);
        // board cavity
        translate([(outerWidth-boxWidth)/2, frontThickness, bottomThickness]) cube([boxWidth, outerDepth + tailLength, boardHeight + 3]);
        // top cavity
        translate([(outerWidth-boxWidth)/2, -0.1, bottomThickness + boardHeight + boxHeight - 0.1]) cube([boxWidth, outerDepth + 10, boardHeight + 0.1]);
        // fixacni vrut
        translate([(outerWidth/2), fixScrewYPosition, bottomThickness + boardHeight + boxHeight]) cylinder(outerHeight, 1.75, 1.75);
        // montazni sroub
        translate([outerWidth/2, outerWidth+tailLength-holdingScrewOffset, -1]) cylinder(bottomThickness+2, holdingScrewRadius, holdingScrewRadius);
    }
    cube([outerWidth,  8.5, bottomThickness + 2.4]);
}