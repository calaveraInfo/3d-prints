width = 142;
height = 135;
thickness = 2.6;
batteryScrewNutDepresionThickness = 1.3;
railDepth = 6;
railWidth = 6.3;
railOffset = 22;
railOverhang = 10;
rimHeight = 12.5;
rimThickness = 3.5;
slotRadius = 6.6/2;
slotNutRadius = 10.6/2;
slotPlasticRadius = 11.6/2;
slotPlasticHeight = 8;
slotOffset1 = 14;
slotOffset2 = slotOffset1+26;
slotOffset3 = slotOffset2+26;
slotOffset4 = slotOffset3+26;
keyboardHeight = 105;
rounding = 5;
panelHeight = 20;
batteryScrewXOffset1 = 52;
batteryScrewXOffset2 = 89;
batteryScrewYOffset = 52;
batteryScrewRadius = 3.8/2;
batteryScrewX = 22;
batteryScrewY = 25;
batteryClearanceMarginX = 2*7;
batteryClearanceMarginY = 2*8;
cableClearanceOffset = 16;
panelX = 50;
powerButtonRadius = 16.2/2;
powerButtonRimRadius = 20/2;
leverSwitchRadius = 12.2/2;
leverSwitchOffset = 30;
panelY = 110;
cornerGap = 4;
panelExtensionWidth = 50;
panelExtensionHeight = 27;
panelExtensionHoleRadius = 14/2;
panelExtensionRimThickness = 2;
panelExtensionRimHeight = 6 + thickness;

batteryScrewNutWidth = 15.5;
batteryScrewNutHeight = 10.5;

higherClearanceHeight = 17;
powerButtonX = panelX;
leverSwitchX = powerButtonX + leverSwitchOffset;
powerButtonRimThickness = rimHeight - 2;
panelCenterY = panelY + panelHeight/2;


difference() {
    // board with rails
    union() {
        // base plate
        cube([width, height, thickness]);
        // rail X
        translate([railOffset, -railDepth, 0]) cube([width-railOffset+railOverhang, railDepth, railWidth]);
        // rail Y
        translate([-railDepth, railOffset, 0]) cube([railDepth, height-railOffset+railOverhang, railWidth]);
        // rim Y
        translate([width-rimThickness, 0, 0]) cube([rimThickness, height, rimHeight]);
        // rim X
        translate([0, height-rimThickness, 0]) cube([width, rimThickness, rimHeight]);
        // panel extension
        /*
        translate([width, height-panelExtensionHeight, 0]) cube([panelExtensionWidth, panelExtensionHeight, thickness]);
        */
        translate([width-panelExtensionWidth, height-panelExtensionHeight-panelExtensionRimThickness, 0]) cube([panelExtensionWidth, panelExtensionRimThickness, panelExtensionRimHeight]);
        translate([width - panelExtensionWidth, height-panelExtensionHeight-panelExtensionRimThickness, 0]) cube([panelExtensionRimThickness, panelExtensionHeight+panelExtensionRimThickness, panelExtensionRimHeight]);
        
        // power button
        translate([powerButtonX, panelCenterY, 0]) cylinder(powerButtonRimThickness, powerButtonRimRadius, powerButtonRimRadius);
        powerButtonRimHeight = height - panelCenterY;
        translate([powerButtonX-powerButtonRimRadius, panelCenterY, 0]) cube([powerButtonRimRadius*2, powerButtonRimHeight, powerButtonRimThickness]);
        
        //translate([width-rimThickness-1, slotOffset4+13, 0]) cube([1, 1, rimHeight]);
    }

    // battery screw holes
    translate([batteryScrewX, batteryScrewY]) union() {
        translate([0, 0, -1]) BatteryScrewHole();
        translate([batteryScrewXOffset1, 0, -1]) BatteryScrewHole();
        translate([batteryScrewXOffset2, 0, -1]) BatteryScrewHole();
        translate([0, batteryScrewYOffset, -1]) BatteryScrewHole();
        translate([batteryScrewXOffset1, batteryScrewYOffset, -1]) BatteryScrewHole();
        translate([batteryScrewXOffset2, batteryScrewYOffset, -1]) BatteryScrewHole();
    }
    
    // battery clearance
    translate([batteryScrewX, batteryScrewY + batteryClearanceMarginY/2, -1]) {
        batteryClearanceHeight = batteryScrewYOffset - batteryClearanceMarginY;
        hull() {
            RoundedCube(batteryScrewXOffset2, batteryClearanceHeight, railWidth, rounding);
            cableClearanceHeight = batteryClearanceHeight/2;
            translate([-cableClearanceOffset, (batteryClearanceHeight - cableClearanceHeight)/2, 0]) RoundedCube(batteryScrewXOffset2, cableClearanceHeight, railWidth, rounding);
        }
    }
    translate([batteryScrewX, batteryScrewY + batteryScrewYOffset + batteryClearanceMarginY/2, -1])
    RoundedCube(batteryScrewXOffset2, higherClearanceHeight, railWidth, rounding);
    
    // panel
    translate([powerButtonX, panelCenterY, -1]) cylinder(rimHeight+2, powerButtonRadius, powerButtonRadius);
    translate([leverSwitchX, panelCenterY, -1]) cylinder(rimHeight+2, leverSwitchRadius, leverSwitchRadius);
    
    // panel extension
    //translate([width+panelExtensionWidth/2, height-panelExtensionHeight/2, -1]) cylinder(rimHeight, panelExtensionHoleRadius, panelExtensionHoleRadius);
    
    // slots
    slotNutHeight = rimHeight-slotNutRadius;
    translate([width-rimThickness-1, slotOffset1, slotNutHeight]) rotate([0, 90, 0]) {
        cylinder(rimThickness + 2, slotRadius, slotRadius);
        translate([0, 0, -rimThickness*2+0.01]) cylinder(slotPlasticHeight, slotPlasticRadius, slotPlasticRadius);
    }
    translate([width-rimThickness-1, slotOffset2, slotNutHeight]) rotate([0, 90, 0]) {
        cylinder(rimThickness + 2, slotRadius, slotRadius);
        translate([0, 0, -rimThickness*2+0.01]) cylinder(slotPlasticHeight, slotPlasticRadius, slotPlasticRadius);
    }
    translate([width-rimThickness-1, slotOffset3, slotNutHeight]) rotate([0, 90, 0]) {
        cylinder(rimThickness + 2, slotRadius, slotRadius);
        translate([0, 0, -rimThickness*2+0.01]) cylinder(slotPlasticHeight, slotPlasticRadius, slotPlasticRadius);
    }
    translate([width-rimThickness-1, slotOffset4, slotNutHeight]) rotate([0, 90, 0]) {
        cylinder(rimThickness + 2, slotRadius, slotRadius);
        translate([0, 0, -rimThickness*2+0.01]) cylinder(slotPlasticHeight, slotPlasticRadius, slotPlasticRadius);
    }
    
    // corner gap
    translate([-1, 0, -1]) cube([cornerGap, railOffset, railWidth]);
    translate([0, -1, -1]) cube([railOffset, cornerGap, railWidth]);
    translate([-cornerGap-1, -cornerGap-1, -1]) rotate([0, 0, -45]) translate([-railOffset/2, 0, -1])  cube([railOffset, railOffset, railWidth]);
    
    // battery screw nut depression
    translate([batteryScrewX + batteryScrewXOffset2 - batteryScrewNutWidth/2, batteryScrewY - batteryScrewNutHeight/2, batteryScrewNutDepresionThickness]) cube([batteryScrewNutWidth, batteryScrewNutHeight, thickness]);
    translate([batteryScrewX + batteryScrewXOffset2 - batteryScrewNutWidth/2, batteryScrewY + batteryScrewYOffset - batteryScrewNutHeight/2, batteryScrewNutDepresionThickness]) cube([batteryScrewNutWidth, batteryScrewNutHeight, thickness]);
}

module RoundedCube(cubeX, cubeY, cubeZ, rounding)
{
    translate([rounding, rounding, 0]) minkowski() {
        cube([cubeX-2*rounding, cubeY-2*rounding, cubeZ]);
        cylinder(cubeZ, rounding, rounding);
    }
}

module BatteryScrewHole() {
    cylinder(railWidth, batteryScrewRadius, batteryScrewRadius);
}