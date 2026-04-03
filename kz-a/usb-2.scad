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
screwsHeight = 9.5;
fixationScrewRadius = 2.6;

difference() {
    union() {
        cube([outerWidth, tailLength, outerHeight - bottomThickness - boardHeight]);
        translate([(outerWidth-boxWidth)/2, -outerDepth, boxHeight]) cube([boxWidth-0.1, outerDepth, boardHeight - 0.1]);
    }
    translate([(outerWidth-boxWidth)/2, -3, -0.1]) cube([boxWidth, tailLength, screwsHeight + 0.1]);
    // zadni sroub
    translate([outerWidth/2, -3, boxHeight - 4]) rotate([-90, 0, 0]) cylinder(tailLength, 5, 5);
    translate([outerWidth/2, 0.1, boxHeight - 4]) rotate([-90, 0, 0]) cylinder(tailLength, 2.6, 2.6);
    // bocni srouby
    translate([-0.1, 5, 4.9]) rotate([0, 90, 0]) cylinder(outerWidth + 0.2, 2.6, 2.6);
    // fixacni vrut
    translate([outerWidth/2, -outerDepth + fixScrewYPosition, 0]) cylinder(outerHeight, 1.75, 1.75);
    translate([(outerWidth-screwsWidth)/2, 0.1, -0.1]) cube([screwsWidth, tailLength, 3]);
}