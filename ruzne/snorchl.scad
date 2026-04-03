innerRadius = 22/2;
tubeHeight = 10;
tubeThickness = 2;
gap = 4.6;

holderThickness = 3;
holderSphereRadius = 70;
holderHeight = 50;
holderWidth = 15;
holderDepth = 10;
holderGap = 4;

holderLegConnection = 8;
outerRadius = innerRadius + tubeThickness;
holderGapHeight = holderHeight - holderLegConnection;

holder();
//ring();

module holder()
{
    difference()
    {
        intersection ()
        {
            translate([holderWidth-holderSphereRadius, 0, holderHeight/2]) sphere(holderSphereRadius);
            translate([0, -holderDepth/2, 0]) cube([holderWidth, holderDepth, holderHeight]);
        }
        translate([holderThickness, -holderDepth/2-1, -1]) cube([holderGap, holderDepth + 2, holderGapHeight]);
    }
}

module ring()
{
    difference()
    {
        union()
        {
            cylinder(tubeHeight, outerRadius, outerRadius);
        }
        translate([0, 0, -1]) cylinder(tubeHeight+2, innerRadius, innerRadius);
        translate([-outerRadius-1, 0, -1]) cube([outerRadius, gap, tubeHeight+2]);
    }
}