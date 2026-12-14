use <../Dollo/NEW_long_ties/include.scad>;
use <../Table_legs/Table_legs.scad>;

// corners
cw = 185 + 18.2;
cwi = cw - 1.5*19.1;

cl = 183.4;
cli = cl - 1.5*19.1;

echo("Corners:")
echo(cw);
echo(cwi);
echo(cl);
echo(cli);

// bottom and top
btw = 180;
btwi = btw - 19.1;
btl = cl;
btli = cli;

echo("Bottom and top:")
echo(btw);
echo(btwi);
echo(btl);
echo(btli);

// sides
sw = 155.7;
swi = sw - 1.5*19.1;
sl = 183.4;
sli = sl - 19.1;

echo("Sides:")
echo(sw);
echo(swi);
echo(sl);
echo(sli);

// center
ccw = 137.5;
ccwi = ccw - 19.1;
ccl = sl;
ccli = ccl - 19.1;

echo("Center:")
echo(ccw);
echo(ccwi);
echo(ccl);
echo(ccli);



//mock_screw();

//debug();


//table_top_600x550_mockup();


//table_top_drill_jig_corner();
//table_top_drill_jig_middle();

//table_top_assembly_helper();
//table_top_assembly_helper_2();

//table_top_inner_corner_block();
//table_top_inner_block(74.6);
//table_top_inner_block(54.6);
//table_top_inner_block(60.8);
//table_top_inner_block(63.8);

//table_top_corner_plate();
//table_top_corner_plate_2();
//table_top_bottom_top_plate();
//table_top_side_plate();
//table_top_center_plate();

//table_top_inner_leg_spacer();
//table_top_inner_leg_spacer_2();

//table_top_joiner_1();
table_top_joiner_1_split_1();
//table_top_joiner_1_split_2();
//table_top_joiner_1_split_3();

//table_top_joiner_2();
//table_top_joiner_2_split_1();
//table_top_joiner_2_split_2();
//table_top_joiner_2_split_3();


module mock_screw() {
    hull() {
        cylinder(d=6.9, h=0.4, $fn=30);
        cylinder(d=3.4, h=2.2, $fn=30);
    }

    hull() {
        cylinder(d=0.1, h=29.3, $fn=30);
        cylinder(d=3.4, h=27, $fn=30);
    }
}

module _corner_blocks() {
    translate([-cwi/2, -cli/2, 0])
    intersection() {
        table_top_inner_corner_block();

//        translate([0, 0, -5])
//        cube([200, 200, 20], center=true);
    }

    translate([-cwi/2, cli/2 + 0.5, 0])
    rotate([0, 0, -90])
    intersection() {
        table_top_inner_corner_block();

//        translate([0, 0, -5])
//        cube([200, 200, 20], center=true);
    }

    translate([cwi/2 + 0.7, -cli/2, 0])
    rotate([0, 0, 90])
    intersection() {
        table_top_inner_corner_block();

//        translate([0, 0, -5])
//        cube([200, 200, 20], center=true);
    }

    translate([cwi/2 + 0.7, cli/2 + 0.5, 0])
    rotate([0, 0, 180])
    intersection() {
        table_top_inner_corner_block();

//        translate([0, 0, -5])
//        cube([200, 200, 20], center=true);
    }

    translate([0.7/2, cli/2 + 0.5, 12/2])
    rotate([90, 0, 0])
    table_top_inner_block(74.6);

    translate([0.7/2, -cli/2, 12/2])
    rotate([90, 0, 180])
    table_top_inner_block(74.6);

    translate([cwi/2 + 0.7, 0.5/2, 12/2])
    rotate([90, 0, -90])
    table_top_inner_block(54.6);

    translate([-cwi/2, 0.5/2, 12/2])
    rotate([90, 0, 90])
    table_top_inner_block(54.6);
}

module _bottom_top_blocks() {
    translate([-btwi/2, -btli/2, 0])
    intersection() {
        table_top_inner_corner_block();

//        translate([0, 0, -5])
//        cube([200, 200, 20], center=true);
    }

    translate([-btwi/2, btli/2 + 0.5, 0])
    rotate([0, 0, -90])
    intersection() {
        table_top_inner_corner_block();

//        translate([0, 0, -5])
//        cube([200, 200, 20], center=true);
    }

    translate([btwi/2, -btli/2, 0])
    rotate([0, 0, 90])
    intersection() {
        table_top_inner_corner_block();

//        translate([0, 0, -5])
//        cube([200, 200, 20], center=true);
    }

    translate([btwi/2, btli/2 + 0.5, 0])
    rotate([0, 0, 180])
    intersection() {
        table_top_inner_corner_block();

//        translate([0, 0, -5])
//        cube([200, 200, 20], center=true);
    }

    translate([0, btli/2 + 0.5, 12/2])
    rotate([90, 0, 0])
    table_top_inner_block(60.8);

    translate([0, -btli/2, 12/2])
    rotate([90, 0, 180])
    table_top_inner_block(60.8);

    translate([btwi/2, 0, 12/2])
    rotate([90, 0, -90])
    table_top_inner_block(54.6);

    translate([-btwi/2, 0, 12/2])
    rotate([90, 0, 90])
    table_top_inner_block(54.6);
}

module _side_blocks() {
    translate([-swi/2, -sli/2, 0])
    intersection() {
        table_top_inner_corner_block();

//        translate([0, 0, -5])
//        cube([200, 200, 20], center=true);
    }

    translate([-swi/2, sli/2, 0])
    rotate([0, 0, -90])
    intersection() {
        table_top_inner_corner_block();

//        translate([0, 0, -5])
//        cube([200, 200, 20], center=true);
    }

    translate([swi/2 + 0.5, -sli/2, 0])
    rotate([0, 0, 90])
    intersection() {
        table_top_inner_corner_block();

//        translate([0, 0, -5])
//        cube([200, 200, 20], center=true);
    }

    translate([swi/2 + 0.5, sli/2, 0])
    rotate([0, 0, 180])
    intersection() {
        table_top_inner_corner_block();

//        translate([0, 0, -5])
//        cube([200, 200, 20], center=true);
    }

    translate([-swi/2, 0, 12/2])
    rotate([90, 0, 90])
    table_top_inner_block(63.8);

    translate([swi/2 + 0.5, 0, 12/2])
    rotate([90, 0, -90])
    table_top_inner_block(63.8);
}

module _center_blocks() {
    translate([-ccwi/2, -ccli/2, 0])
    intersection() {
        table_top_inner_corner_block();

//        translate([0, 0, -5])
//        cube([200, 200, 20], center=true);
    }

    translate([-ccwi/2, ccli/2, 0])
    rotate([0, 0, -90])
    intersection() {
        table_top_inner_corner_block();

//        translate([0, 0, -5])
//        cube([200, 200, 20], center=true);
    }

    translate([ccwi/2, -ccli/2, 0])
    rotate([0, 0, 90])
    intersection() {
        table_top_inner_corner_block();

//        translate([0, 0, -5])
//        cube([200, 200, 20], center=true);
    }

    translate([ccwi/2, ccli/2, 0])
    rotate([0, 0, 180])
    intersection() {
        table_top_inner_corner_block();

//        translate([0, 0, -5])
//        cube([200, 200, 20], center=true);
    }

    translate([-ccwi/2, 0, 12/2])
    rotate([90, 0, 90])
    table_top_inner_block(63.8);

    translate([ccwi/2 + 0.5, 0, 12/2])
    rotate([90, 0, -90])
    table_top_inner_block(63.8);
}

module debug() {
    table_top_600x550_mockup();

    translate([1480/2 + 586.5/2 + 15.1, 0, 49])
    rotate([180, 0, 0])
    ikea_tabletop_mockup();

    render()
    translate([
        -550/2 + cwi/2 + 0.2, -550/2 + cli/2 + 18.6, 45 - 27
    ])
    _corner_blocks();

    render()
    translate([
        -550/2 + cwi/2 + 0.2, 550/2 - cli/2 - 18.6, 45 - 27
    ])
    _corner_blocks();

    render()
    translate([
        550/2 - cwi/2 - 0.9, 550/2 - cli/2 - 18.6, 45 - 27
    ])
    _corner_blocks();

    render()
    translate([
        550/2 - cwi/2 - 0.9, -550/2 + cli/2 + 18.6, 45 - 27
    ])
    _corner_blocks();

    translate([-550/2 + 14, -550/2 + 51.3, 45 - 20])
    rotate([0, -90, 0])
    mock_screw();

    color("darkgrey")
    translate([
        -550/2 - 18.2 + cw/2,
        -550/2 + cl/2, 45 + 4
    ])
    rotate([0, 180, 0])
    table_top_corner_plate();

    color("darkgrey")
    translate([
        550/2 + 18.2 - cw/2,
        -550/2 + cl/2, 45 + 4
    ])
    rotate([0, 180, 0])
    table_top_corner_plate_2();

    color("darkgrey")
    translate([
        0, -550/2 + cl/2, 45 + 4
    ])
    rotate([0, 180, 0])
    table_top_bottom_top_plate();

    color("darkgrey")
    translate([
        -550/2 - 18.2 + sw/2, 0, 45 + 4
    ])
    rotate([0, 180, 0])
    table_top_side_plate();

    color("darkgrey")
    translate([
        550/2 + 18.2 - sw/2, 0, 45 + 4
    ])
    rotate([0, 180, 180])
    table_top_side_plate();

    color("darkgrey")
    translate([-ccw/2, 0,  45 + 4])
    rotate([0, 180, 0])
    table_top_center_plate();

    color("darkgrey")
    translate([ccw/2, 0,  45 + 4])
    rotate([0, 180, 180])
    table_top_center_plate();    

    translate([-550/2 + cwi/2 + 0.2, 550/2 - cli/2 - 18.4, 18])
    rotate([0, 180, 0])
    table_top_inner_leg_spacer_2();

    translate([-550/2 + cwi/2 + 0.2, -550/2 + cli/2 + 18.4, 18])
    rotate([180, 0, 0])
    table_top_inner_leg_spacer();

    translate([
        0, -550/2 + cli/2 + 18.6, 45 - 27
    ])
    _bottom_top_blocks();

    translate([
        0, 550/2 - cli/2 - 18.6, 45 - 27
    ])
    _bottom_top_blocks();

    translate([
        -550/2 + swi/2 + 0.2, 0, 45 - 27
    ])
    _side_blocks();

    translate([
        550/2 - swi/2 - 0.7, 0, 45 - 27
    ])
    _side_blocks();

    translate([-ccwi/2 - 18.6/2, 0, 45 - 27])
    _center_blocks();

    translate([ccwi/2 + 18.6/2, 0, 45 - 27])
    _center_blocks();

    translate([586.5/2 + 15/2, 0, 1])
    rotate([0, 0, 90])
    table_top_joiner_1();

    translate([586.5/2 + 15/2, 0, 49])
    rotate([180, 0, 90])
    table_top_joiner_2();
}

module table_top_600x550_mockup() {
    h = 45;

    // main beams
    translate([-550/2 - 18.2/2, 0, h/2])
    cube([18.2, 550, h], center=true);

    translate([550/2 + 18.2/2, 0, h/2])
    cube([18.2, 550, h], center=true);

    translate([0, 550/2 - 18.2/2, h/2])
    cube([550, 18.2, h], center=true);

    translate([0, -550/2 + 18.2/2, h/2])
    cube([550, 18.2, h], center=true);

    translate([0, 550/2 - 183.3, h/2])
    cube([550, 18.2, h], center=true);

    translate([0, -550/2 + 183.3, h/2])
    cube([550, 18.2, h], center=true);

    // small beams
    translate([
        -550/2 + 185, -550/2 + 18.2 + 156/2, h/2
    ])
    cube([18.2, 156, h], center=true);

    translate([
        550/2 - 185, -550/2 + 18.2 + 156/2, h/2
    ])
    cube([18.2, 156, h], center=true);

    translate([
        -550/2 + 185, 550/2 - 18.2 - 156/2, h/2
    ])
    cube([18.2, 156, h], center=true);

    translate([
        550/2 - 185, 550/2 - 18.2 - 156/2, h/2
    ])
    cube([18.2, 156, h], center=true);

    translate([
        -550/2 + 137.5, 0, h/2
    ])
    cube([18.2, 165.2, h], center=true);

    translate([
        0, 0, h/2
    ])
    cube([18.2, 165.2, h], center=true);

    translate([
        550/2 - 137.5, 0, h/2
    ])
    cube([18.2, 165.2, h], center=true);

    // legs
    translate([-550/2 - 18.2 + 25, 550/2 - 25, 0])
    rotate([180, 0, 0])
    leg_assembly();
//
//
//    // assembly helpers
//    color("grey")
//    translate([147.5, -110.9, -10])
//    table_top_assembly_helper();
//
//    color("grey")
//    translate([147.5, 110.9, -10])
//    rotate([0, 0, 180])
//    table_top_assembly_helper_2();
}

module _hex_pattern() {
    step = 40;
    hc = 38;

    rotate([0, 0, -30])
    for(j = [0:20]) {
        translate([0, j*step, 0])
        rotate([0, 0, -60])
        for (i = [0:49]) {
            translate([0, i*step, 0])
            cylinder(
                d=hc, h=60,
                center=true, $fn=6
            );

            translate([0, -i*step, 0])
            cylinder(
                d=hc, h=60,
                center=true, $fn=6
            );
        }

        translate([0, -j*step, 0])
        rotate([0, 0, -60])
        for (i = [0:49]) {
            translate([0, i*step, 0])
            cylinder(
                d=hc, h=60,
                center=true, $fn=6
            );

            translate([0, -i*step, 0])
            cylinder(
                d=hc, h=60,
                center=true, $fn=6
            );
        }
    }
}

module table_top_drill_jig_corner() {
    difference() {
        union() {
            translate([0, 0, 45/2])
            cube([40, 40, 45], center=true);

            translate([
                -40/2 + 5 + 18.1/2, -40/2, 45/2
            ])
            cube([10, 10, 45], center=true);

            translate([
                -40/2, -40/2 + 5 + 18.1/2, 45/2
            ])
            cube([10, 10, 45], center=true);
        }

        translate([20, 20, 45/2 - 5])
        cube([40, 40, 45], center=true);

        translate([5, 5, 45/2 + 5])
        cube([40, 40, 45], center=true);

        translate([-40/2 + 5 + 18.2/2, 0, 5 + 5])
        rotate([90, 0, 0])
        cylinder(d=2, h=60, center=true, $fn=20);

        translate([-40/2 + 5 + 18.2/2, 0, 5 + 40 - 5])
        rotate([90, 0, 0])
        cylinder(d=2, h=60, center=true, $fn=20);

        translate([0, -40/2 + 5 + 18.2/2, 5 + 5])
        rotate([0, 90, 0])
        cylinder(d=2, h=60, center=true, $fn=20);

        translate([0, -40/2 + 5 + 18.2/2, 5 + 40 - 5])
        rotate([0, 90, 0])
        cylinder(d=2, h=60, center=true, $fn=20);
    }
}

module table_top_drill_jig_middle() {
    difference() {
        translate([0, 0, 45/2])
        cube([40, 30, 45], center=true);

        translate([0, 15, 45/2 + 5])
        cube([50, 30, 45], center=true);

        translate([-49, 0, 0])
        rotate([0, 23, 0])
        cube([50, 60, 200], center=true);

        translate([49, 0, 0])
        rotate([0, -23, 0])
        cube([50, 60, 200], center=true);

        translate([0, 0, 5 + 5])
        rotate([90, 0, 0])
        cylinder(d=2, h=60, center=true, $fn=20);

        translate([0, 0, 5 + 40 - 5])
        rotate([90, 0, 0])
        cylinder(d=2, h=60, center=true, $fn=20);

        translate([0, 0, 5 + 40/2])
        chamfered_cube(
            2, 100, 15, 0.9, center=true
        );
    }
}

module table_top_assembly_helper() {
    difference() {
        union() {
            hull() {
                translate([0, 30/2, 10/2])
                cube([80, 30, 10], center=true);

                translate([0, 83.5, 10/2])
                cube([40, 10, 10], center=true);
            }

            translate([0, 10/2, 50/2])
            cube([80, 10, 50], center=true);

            translate([
                10/2 + 18.3/2 - 10,
                60/2 + 28.5, 50/2
            ])
            cube([10, 60, 50], center=true);
        }

        translate([-10, 0, 5 + 10])
        rotate([90, 0, 0])
        cylinder(d=2, h=60, center=true, $fn=20);

        translate([-10, 0, 10 + 40 - 5])
        rotate([90, 0, 0])
        cylinder(d=2, h=60, center=true, $fn=20);

        translate([-10, 12, 0])
        chamfered_cube(26, 10, 30, 4, center=true);
    }
}

module table_top_assembly_helper_2() {
    mirror([1, 0, 0])
    table_top_assembly_helper();
}

module _screw_hole() {
    union() {
        cylinder(d=3.5, h=100, center=true, $fn=30);
        chamfered_cylinder(7.6, 20, 2.1, $fn=30);
    }
}

module table_top_inner_corner_block() {
    difference() {
        union() {
            cube([50, 14, 12]);
            cube([14, 50, 12]);
            cube([50, 3.7, 27]);
            cube([3.7, 50, 27]);

            translate([20/2, 20/2, 0])
            cylinder(d=20, h=12, $fn=30);
        }

        translate([11.4, 50 - 11, 12/2])
        rotate([0, 90, 0])
        _screw_hole();

        translate([50 - 16, 11.4, 12/2])
        rotate([-90, 0, 0])
        _screw_hole();

        translate([0, 50, 12/2])
        rotate([0, 45, 0])
        cube([5, 15, 5], center=true);

        translate([50, 0, 12/2])
        rotate([45, 0, 0])
        cube([15, 5, 5], center=true);

        rotate([0, 0, -45])
        cube([10, 3, 100], center=true);

        translate([20/2, 20/2, 0])
        cylinder(d=5.5, h=100, center=true, $fn=30);

        translate([20/2, 20/2, 0])
        difference() {
            cylinder(d=11.2, h=10, center=true, $fn=30);

            translate([0, 10/2 + 5/2, 10/2 + 2/2 - 0.4])
            cube([20, 10, 2], center=true);

            translate([0, -10/2 - 5/2, 10/2 + 2/2 - 0.4])
            cube([20, 10, 2], center=true);

            translate([10/2 + 5/2, 0, 10/2 + 2/2 - 0.2])
            cube([10, 20, 2], center=true);

            translate([-10/2 - 5/2, 0, 10/2 + 2/2 - 0.2])
            cube([10, 20, 2], center=true);
        }

        translate([7, 18, -1])
        _plate_mount_hole();

        translate([18, 7, -1])
        _plate_mount_hole();
    }
}

module table_top_inner_block(w) {
    difference() {
        intersection() {
            union() {
                translate([0, 0, 14/2])
                cube([w, 12, 14], center=true);

                rotate([45, 0, 0])
                cube([w + 15, 4.8, 4.8], center=true);
            }

            translate([0, 0, 14/2])
            cube([w*2, 12, 14], center=true);
        }

        translate([-15, 0, 11.4])
        _screw_hole();

        translate([15, 0, 11.4])
        _screw_hole();

        translate([0, 0, 14/2])
        rotate([90, 0, 0])
        cylinder(d=5.5, h=100, center=true, $fn=30);

        translate([0, -1, 14/2])
        rotate([90, 0, 0])
        cylinder(d=10.2, h=20, $fn=30);

        translate([8, 10, 14/2])
        rotate([90, 0, 0])
        _plate_mount_hole();

        translate([-8, 10, 14/2])
        rotate([90, 0, 0])
        _plate_mount_hole();

        translate([w/2 - 5, 10, 14/2])
        rotate([90, 0, 0])
        _plate_mount_hole();

        translate([-w/2  + 5, 10, 14/2])
        rotate([90, 0, 0])
        _plate_mount_hole();
    }
}

module table_top_inner_leg_spacer() {
    difference() {
        hull() {
            translate([-cwi/2 + 30/2, cli/2 - 30/2, 18/2])
            rounded_cube_side(
                30, 30, 18, 10, center=true, $fn=40
            );

            translate([-cwi/2 + 30/2, -cli/2 + 30/2, 18/2])
            rounded_cube_side(
                30, 30, 18, 10, center=true, $fn=40
            );

            translate([28, cli/2 - 30/2, 18/2])
            rounded_cube_side(
                30, 30, 18, 10, center=true, $fn=40
            );

            translate([-15, -cli/2 + 30/2, 18/2])
            rounded_cube_side(
                30, 30, 18, 10, center=true, $fn=40
            );
        }

        // leg screw holes
        translate([-cwi/2 + 7.6, cli/2 - 7.6, -1])
        _plate_mount_hole();

        translate([9.25, cli/2 - 7.6, -1])
        _plate_mount_hole();

        translate([-cwi/2 + 7.6, -19.2, -1])
        _plate_mount_hole();

        translate([-3.75, -6.15, -1])
        _plate_mount_hole();

        // mount holes
        translate([-cwi/2 + 7, -cli/2 + 17.3, 0])
        cylinder(d=5.2, h=100, center=true, $fn=30);

        translate([-cwi/2 + 18, cli/2 - 7, 0])
        cylinder(d=5.2, h=100, center=true, $fn=30);

        translate([32.6, cli/2 - 7, 0])
        cylinder(d=5.2, h=100, center=true, $fn=30);

        translate([-7.6, -cli/2 + 6.5, 0])
        cylinder(d=5.2, h=100, center=true, $fn=30);

        translate([-cwi/2 + 7.2, -cli/2 + 17.3, 14])
        cylinder(d=9.5, h=100, $fn=30);

        translate([-cwi/2 + 18, cli/2 - 7, 14])
        cylinder(d=9.5, h=100, $fn=30);

        translate([32.6, cli/2 - 7, 14])
        cylinder(d=9.5, h=100, $fn=30);

        translate([-7.6, -cli/2 + 6.5, 14])
        cylinder(d=9.5, h=100, $fn=30);

        // cuts
        hull() {
            translate([-60, -50, 0])
            cylinder(d=10, h=100, center=true, $fn=40);

            translate([-21, -50, 0])
            cylinder(d=10, h=100, center=true, $fn=40);

            translate([-60, -32, 0])
            cylinder(d=10, h=100, center=true, $fn=40);

            translate([-13, -25, 0])
            cylinder(d=10, h=100, center=true, $fn=40);
        }

        hull() {
            translate([-60, 3, 0])
            cylinder(d=10, h=100, center=true, $fn=40);

            translate([-1, 13, 0])
            cylinder(d=10, h=100, center=true, $fn=40);

            translate([-60, 50, 0])
            cylinder(d=10, h=100, center=true, $fn=40);

            translate([12, 50, 0])
            cylinder(d=10, h=100, center=true, $fn=40);
        }

        // forced infill
        translate([28, 30, 3/2 + 2])
        rotate([0, 0, -19])
        cube([0.1, 200, 3], center=true);

        translate([28, 30, 3/2 + 7])
        rotate([0, 0, -19])
        cube([0.1, 200, 3], center=true);

        translate([28, 30, 3/2 + 12])
        rotate([0, 0, -19])
        cube([0.1, 200, 3], center=true);

        translate([-3, -30, 3/2 + 2])
        rotate([0, 0, -19])
        cube([0.1, 200, 3], center=true);

        translate([-3, -30, 3/2 + 7])
        rotate([0, 0, -19])
        cube([0.1, 200, 3], center=true);

        translate([-3, -30, 3/2 + 12])
        rotate([0, 0, -19])
        cube([0.1, 200, 3], center=true);

    }
}

module table_top_inner_leg_spacer_2() {
    mirror([1, 0, 0])
    table_top_inner_leg_spacer();
}

module _plate_mount_hole() {
    d = 2.4;
    h = 100;
    union() {
        cylinder(d=d, h=h, $fn=30);

        for(i = [0:h/2]) {
            translate([0, 0, 1 + i*2])
            hull() {
                cylinder(
                    d=d, h=2, center=true, $fn=30
                );
                cylinder(
                    d=d*1.5, h=0.1,
                    center=true, $fn=30
                );
            }
        }
    }
}

module table_top_corner_plate() {

    difference() {
        union() {
            translate([0, 0, 4/2])
            cube([cw, cl, 4], center=true);

            translate([
                -cw/2 + cwi/2 + 18.6/2,
                cl/2 - cli/2 - 18.6/2, 4 + 15/2
            ])
            difference() {
                cube([cwi, cli, 15], center=true);

                translate([-cwi/2, -cli/2, 0])
                cube([8, 101, 20], center=true);

                translate([-cwi/2, cli/2, 0])
                cube([8, 101, 20], center=true);

                translate([cwi/2, -cli/2, 0])
                cube([8, 101, 20], center=true);

                translate([cwi/2, cli/2, 0])
                cube([8, 101, 20], center=true);

                translate([-cwi/2, -cli/2, 0])
                cube([101, 8, 20], center=true);

                translate([-cwi/2, cli/2, 0])
                cube([101, 8, 20], center=true);

                translate([cwi/2, -cli/2, 0])
                cube([101, 8, 20], center=true);

                translate([cwi/2, cli/2, 0])
                cube([101, 8, 20], center=true);

                difference() {
                    chamfered_cube_side(
                        cwi - 25, cli - 20,
                        25, 5, center=true
                    );

                    translate([-25, 0, 0])
                    cube([6, 200, 100], center=true);

                    translate([25, 0, 0])
                    cube([6, 200, 100], center=true);

                    translate([0, 25, 0])
                    cube([200, 6, 100], center=true);

                    translate([0, -25, 0])
                    cube([200, 6, 100], center=true);
                }
            }
        }

        translate([cw/2, -cl/2, 0])
        rotate([0, 0, 45])
        cube([10, 4, 20], center=true);

        // mount holes
        translate([-cwi/2 + 5, -cli/2 + 14, 2])
        _plate_mount_hole();

        translate([cwi/2 - 14, cli/2 - 5, 2])
        _plate_mount_hole();

        translate([-cwi/2 + 5, cli/2 - 5, 2])
        _plate_mount_hole();

        translate([cwi/2 - 14, -cli/2 + 14, 2])
        _plate_mount_hole();

        translate([cwi/2 - 11, 4.6, 2])
        _plate_mount_hole();

        translate([-cwi/2 + 2, 4.6, 2])
        _plate_mount_hole();

        translate([-4.5, -cli/2 + 11, 2])
        _plate_mount_hole();

        translate([-4.5, cli/2 - 2, 2])
        _plate_mount_hole();

        // pattern
        rotate([45, 0, 0])
        cube([1000, 1, 1], center=true);

        translate([0, -cl/2, 0])
        rotate([45, 0, 0])
        cube([1000, 1, 1], center=true);

        translate([23.8, 0, 0])
        rotate([0, 45, 0])
        cube([1, 1000, 1], center=true);

        translate([-54.2, 0, 0])
        rotate([0, 45, 0])
        cube([1, 1000, 1], center=true);

        translate([-cw/2, 0, 0])
        rotate([0, 45, 0])
        cube([1, 1000, 1], center=true);

        translate([0, cl/2, 0])
        rotate([45, 0, 0])
        cube([1000, 1, 1], center=true);

        translate([cw/2, 0, 0])
        rotate([0, 45, 0])
        cube([1, 1000, 1], center=true);

        // interlocking cuts
        translate([23.8, cl/2, 0])
        union() {
            cube([40, 18, 10], center=true);

            hull() {
                translate([0, 0, -10/2 + 0.7])
                cube([40, 18, 10], center=true);

                translate([0, 0, -10/2 - 1.3])
                cube([44, 22, 10], center=true);
            }
        }

        translate([-cw/2, 0, 0])
        union() {
            cube([18, 40, 10], center=true);

            hull() {
                translate([0, 0, -10/2 + 0.7])
                cube([18, 40, 10], center=true);

                translate([0, 0, -10/2 - 1.3])
                cube([22, 44, 10], center=true);
            }
        }
    }
}

module table_top_bottom_top_plate() {

    difference() {
        union() {
            translate([0, 0, 4/2])
            cube([btw, btl, 4], center=true);

            translate([0, 0, 4/2])
            cube([btw + 18, 39.8, 4], center=true);

            translate([
                0, btl/2 - btli/2 - 18.6/2, 4 + 15/2
            ])
            difference() {
                cube([btwi, btli, 15], center=true);

                translate([-btwi/2, -btli/2, 0])
                cube([8, 101, 20], center=true);

                translate([-btwi/2, btli/2, 0])
                cube([8, 101, 20], center=true);

                translate([btwi/2, -btli/2, 0])
                cube([8, 101, 20], center=true);

                translate([btwi/2, btli/2, 0])
                cube([8, 101, 20], center=true);

                translate([-btwi/2, -btli/2, 0])
                cube([101, 8, 20], center=true);

                translate([-btwi/2, btli/2, 0])
                cube([101, 8, 20], center=true);

                translate([btwi/2, -btli/2, 0])
                cube([101, 8, 20], center=true);

                translate([btwi/2, btli/2, 0])
                cube([101, 8, 20], center=true);

                difference() {
                    chamfered_cube_side(
                        btwi - 25, btli - 20,
                        25, 5, center=true
                    );

                    translate([-25, 0, 0])
                    cube([6, 200, 100], center=true);

                    translate([25, 0, 0])
                    cube([6, 200, 100], center=true);

                    translate([0, 25, 0])
                    cube([200, 6, 100], center=true);

                    translate([0, -25, 0])
                    cube([200, 6, 100], center=true);
                }
            }
        }

        // mount holes
        translate([-btwi/2 + 9.9, -btli/2 + 14, 2])
        _plate_mount_hole();

        translate([btwi/2 - 9.9, btli/2 - 5, 2])
        _plate_mount_hole();

        translate([-btwi/2 + 9.9, btli/2 - 5, 2])
        _plate_mount_hole();

        translate([btwi/2 - 9.9, -btli/2 + 14, 2])
        _plate_mount_hole();

        translate([btwi/2 - 6.7, 4.4, 2])
        _plate_mount_hole();

        translate([-btwi/2 + 6.7, 4.4, 2])
        _plate_mount_hole();

        translate([0, -btli/2 + 11, 2])
        _plate_mount_hole();

        translate([0, btli/2 - 1.8, 2])
        _plate_mount_hole();

        // pattern
        rotate([45, 0, 0])
        cube([1000, 1, 1], center=true);

        translate([0, -btl/2, 0])
        rotate([45, 0, 0])
        cube([1000, 1, 1], center=true);

        rotate([0, 45, 0])
        cube([1, 1000, 1], center=true);

        translate([-btw/2 - 18/2, 0, 0])
        rotate([0, 45, 0])
        cube([1, 1000, 1], center=true);

        translate([0, btl/2, 0])
        rotate([45, 0, 0])
        cube([1000, 1, 1], center=true);

        translate([btw/2 + 18/2, 0, 0])
        rotate([0, 45, 0])
        cube([1, 1000, 1], center=true);

        // chamfers
        translate([btw/2 + 100/2, 100/2 + 40/2, 0])
        hull() {
            translate([0, 0, -10/2 + 0.7])
            cube([100, 100, 10], center=true);

            translate([0, 0, -10/2 + 0.7 - 2])
            cube([104, 104, 10], center=true);
        }

        translate([-btw/2 - 100/2, 100/2 + 40/2, 0])
        hull() {
            translate([0, 0, -10/2 + 0.7])
            cube([100, 100, 10], center=true);

            translate([0, 0, -10/2 + 0.7 - 2])
            cube([104, 104, 10], center=true);
        }

        translate([btw/2 + 100/2, -100/2 - 40/2, 0])
        hull() {
            translate([0, 0, -10/2 + 0.7])
            cube([100, 100, 10], center=true);

            translate([0, 0, -10/2 + 0.7 - 2])
            cube([104, 104, 10], center=true);
        }

        translate([-btw/2 - 100/2, -100/2 - 40/2, 0])
        hull() {
            translate([0, 0, -10/2 + 0.7])
            cube([100, 100, 10], center=true);

            translate([0, 0, -10/2 + 0.7 - 2])
            cube([104, 104, 10], center=true);
        }

        // interlocking cuts
        translate([0, cl/2, 0])
        union() {
            cube([40, 18, 10], center=true);

            hull() {
                translate([0, 0, -10/2 + 0.7])
                cube([40, 18, 10], center=true);

                translate([0, 0, -10/2 - 1.3])
                cube([44, 22, 10], center=true);
            }
        }
    }
}

module table_top_side_plate() {

    difference() {
        union() {
            translate([0, 0, 4/2])
            cube([sw, sl, 4], center=true);

            translate([0, 0, 4/2])
            cube([39.8, sl + 18, 4], center=true);

            translate([
                -sw/2 + swi/2 + 18.6/2, 0, 4 + 15/2
            ])
            difference() {
                cube([swi, sli, 15], center=true);

                translate([-swi/2, -sli/2, 0])
                cube([8, 101, 20], center=true);

                translate([-swi/2, sli/2, 0])
                cube([8, 101, 20], center=true);

                translate([swi/2, -sli/2, 0])
                cube([8, 101, 20], center=true);

                translate([swi/2, sli/2, 0])
                cube([8, 101, 20], center=true);

                translate([-swi/2, -sli/2, 0])
                cube([101, 8, 20], center=true);

                translate([-swi/2, sli/2, 0])
                cube([101, 8, 20], center=true);

                translate([swi/2, -sli/2, 0])
                cube([101, 8, 20], center=true);

                translate([swi/2, sli/2, 0])
                cube([101, 8, 20], center=true);

                difference() {
                    chamfered_cube_side(
                        swi - 25, sli - 20, 25, 5, center=true
                    );

                    translate([-21, 0, 0])
                    cube([6, 200, 100], center=true);

                    translate([21, 0, 0])
                    cube([6, 200, 100], center=true);

                    translate([0, 21, 0])
                    cube([200, 6, 100], center=true);

                    translate([0, -21, 0])
                    cube([200, 6, 100], center=true);
                }
            }
        }

        // mount holes
        translate([-swi/2 + 5.2, -sli/2 + 9.7, 2])
        _plate_mount_hole();

        translate([swi/2 - 14.1, sli/2 - 9.7, 2])
        _plate_mount_hole();

        translate([-swi/2 + 5.2, sli/2 - 9.7, 2])
        _plate_mount_hole();

        translate([swi/2 - 14.1, -sli/2 + 9.7, 2])
        _plate_mount_hole();

        translate([swi/2 - 11, 0, 2])
        _plate_mount_hole();

        translate([-swi/2 + 2.1, 0, 2])
        _plate_mount_hole();

        translate([-4.2, -sli/2 + 6.7, 2])
        _plate_mount_hole();

        translate([-4.2, sli/2 - 6.7, 2])
        _plate_mount_hole();

        // pattern
        rotate([45, 0, 0])
        cube([1000, 1, 1], center=true);

        translate([0, -sl/2 - 18/2, 0])
        rotate([45, 0, 0])
        cube([1000, 1, 1], center=true);

        translate([-sw/2, 0, 0])
        rotate([0, 45, 0])
        cube([1, 1000, 1], center=true);

        rotate([0, 45, 0])
        cube([1, 1000, 1], center=true);

        translate([0, sl/2 + 18/2, 0])
        rotate([45, 0, 0])
        cube([1000, 1, 1], center=true);

        translate([sw/2, 0, 0])
        rotate([0, 45, 0])
        cube([1, 1000, 1], center=true);

        // chamfers
        translate([100/2 + 40/2, sl/2 + 100/2, 0])
        hull() {
            translate([0, 0, -10/2 + 0.7])
            cube([100, 100, 10], center=true);

            translate([0, 0, -10/2 + 0.7 - 2])
            cube([104, 104, 10], center=true);
        }

        translate([-100/2 - 40/2, sl/2 + 100/2, 0])
        hull() {
            translate([0, 0, -10/2 + 0.7])
            cube([100, 100, 10], center=true);

            translate([0, 0, -10/2 + 0.7 - 2])
            cube([104, 104, 10], center=true);
        }

        translate([100/2 + 40/2, -sl/2 - 100/2, 0])
        hull() {
            translate([0, 0, -10/2 + 0.7])
            cube([100, 100, 10], center=true);

            translate([0, 0, -10/2 + 0.7 - 2])
            cube([104, 104, 10], center=true);
        }

        translate([-100/2 - 40/2, -sl/2 - 100/2, 0])
        hull() {
            translate([0, 0, -10/2 + 0.7])
            cube([100, 100, 10], center=true);

            translate([0, 0, -10/2 + 0.7 - 2])
            cube([104, 104, 10], center=true);
        }

        // interlocking cuts
        translate([-sw/2, 0, 0])
        union() {
            cube([18, 40, 10], center=true);

            hull() {
                translate([0, 0, -10/2 + 0.7])
                cube([18, 40, 10], center=true);

                translate([0, 0, -10/2 - 1.3])
                cube([22, 44, 10], center=true);
            }
        }
    }
}

module table_top_center_plate() {

    difference() {
        union() {
            translate([0, 0, 4/2])
            cube([ccw, ccl, 4], center=true);

            translate([-ccw/2 + (39.8/2)/2, 0, 4/2])
            cube([39.8/2, ccl + 18, 4], center=true);

            translate([18/2, 0, 4/2])
            cube([ccw, 39.8, 4], center=true);

            translate([-18/2, (39.8/2)/2 + 0.05, 4/2])
            cube([ccw, 39.8/2, 4], center=true);

            translate([0, 0, 4 + 15/2])
            difference() {
                cube([ccwi, ccli, 15], center=true);

                translate([-ccwi/2, -ccli/2, 0])
                cube([8, 101, 20], center=true);

                translate([-ccwi/2, ccli/2, 0])
                cube([8, 101, 20], center=true);

                translate([ccwi/2, -ccli/2, 0])
                cube([8, 101, 20], center=true);

                translate([ccwi/2, ccli/2, 0])
                cube([8, 101, 20], center=true);

                translate([-ccwi/2, -ccli/2, 0])
                cube([101, 8, 20], center=true);

                translate([-ccwi/2, ccli/2, 0])
                cube([101, 8, 20], center=true);

                translate([ccwi/2, -ccli/2, 0])
                cube([101, 8, 20], center=true);

                translate([ccwi/2, ccli/2, 0])
                cube([101, 8, 20], center=true);

                difference() {
                    chamfered_cube_side(
                        ccwi - 25, ccli - 20,
                        25, 5, center=true
                    );

                    translate([-21, 0, 0])
                    cube([6, 200, 100], center=true);

                    translate([21, 0, 0])
                    cube([6, 200, 100], center=true);

                    translate([0, 21, 0])
                    cube([200, 6, 100], center=true);

                    translate([0, -21, 0])
                    cube([200, 6, 100], center=true);
                }
            }
        }

        // mount holes
        translate([-ccwi/2 + 9.6, -ccli/2 + 9.6, 2])
        _plate_mount_hole();

        translate([ccwi/2 - 9.6, ccli/2 - 9.6, 2])
        _plate_mount_hole();

        translate([-ccwi/2 + 9.6, ccli/2 - 9.6, 2])
        _plate_mount_hole();

        translate([ccwi/2 - 9.6, -ccli/2 + 9.6, 2])
        _plate_mount_hole();

        translate([ccwi/2 - 4.7, 0, 2])
        _plate_mount_hole();

        translate([-ccwi/2 + 4.7, 0, 2])
        _plate_mount_hole();

        translate([0, -ccli/2 + 6.7, 2])
        _plate_mount_hole();

        translate([0, ccli/2 - 6.7, 2])
        _plate_mount_hole();

        // pattern
        rotate([45, 0, 0])
        cube([1000, 1, 1], center=true);

        translate([0, -ccl/2 - 18/2, 0])
        rotate([45, 0, 0])
        cube([1000, 1, 1], center=true);

        translate([-ccw/2 - 18/2, 0, 0])
        rotate([0, 45, 0])
        cube([1, 1000, 1], center=true);

        translate([21.2, 0, 0])
        rotate([0, 45, 0])
        cube([1, 1000, 1], center=true);

        translate([0, ccl/2 + 18/2, 0])
        rotate([45, 0, 0])
        cube([1000, 1, 1], center=true);

        translate([ccw/2 + 18/2, 0, 0])
        rotate([0, 45, 0])
        cube([1, 1000, 1], center=true);

        // chamfers
        translate([40/2, ccl/2 + 100/2, 0])
        hull() {
            translate([0, 0, -10/2 + 0.7])
            cube([ccw, 100, 10], center=true);

            translate([0, 0, -10/2 + 0.7 - 2])
            cube([ccw + 4, 104, 10], center=true);
        }

        translate([40/2, -ccl/2 - 100/2, 0])
        hull() {
            translate([0, 0, -10/2 + 0.7])
            cube([ccw, 100, 10], center=true);

            translate([0, 0, -10/2 + 0.7 - 2])
            cube([ccw + 4, 104, 10], center=true);
        }

        translate([ccw/2 + 100/2, 100/2 + 40/2, 0])
        hull() {
            translate([0, 0, -10/2 + 0.7])
            cube([100, 100, 10], center=true);

            translate([0, 0, -10/2 + 0.7 - 2])
            cube([104, 104, 10], center=true);
        }

        translate([ccw/2 + 100/2, -100/2 - 40/2, 0])
        hull() {
            translate([0, 0, -10/2 + 0.7])
            cube([100, 100, 10], center=true);

            translate([0, 0, -10/2 + 0.7 - 2])
            cube([104, 104, 10], center=true);
        }

        translate([-ccw/2 - 100/2, 100/2 + 40/2, 0])
        hull() {
            translate([0, 0, -10/2 + 0.7])
            cube([100, 100, 10], center=true);

            translate([0, 0, -10/2 + 0.7 - 2])
            cube([104, 104, 10], center=true);
        }

        translate([-ccw/2 - 100/2, -100/2, 0])
        hull() {
            translate([0, 0, -10/2 + 0.7])
            cube([100, 100, 10], center=true);

            translate([0, 0, -10/2 + 0.7 - 2])
            cube([104, 104, 10], center=true);
        }

        // interlocking cuts
        translate([-ccw/2, -20/2, 0])
        union() {
            cube([18, 20, 10], center=true);

            hull() {
                translate([0, 0, -10/2 + 0.7])
                cube([18, 20, 10], center=true);

                translate([0, 0, -10/2 - 1.3])
                cube([22, 24, 10], center=true);
            }
        }
    }
}

module table_top_corner_plate_2() {
    mirror([1, 0, 0])
    table_top_corner_plate();
}

module table_top_joiner_1() {
    difference() {
        translate([0, 0, 24/2])
        cube([550, 15, 24], center=true);

        translate([0, 0, 24 + 20/2 - 2])
        chamfered_cube(600, 10, 20, 2, center=true);

        for(i = [0:9]) {
            translate([-510/2 + i*56.6, -15/2 + 5, 24/2])
            rotate([90, 0, 0])
            _screw_hole();
        }

        for(i = [0:2]) {
            translate([-490/2 + i*94, 0, 6])
            rotate([180, 0, 0])
            _screw_hole();

            translate([490/2 - i*94, 0, 6])
            rotate([180, 0, 0])
            _screw_hole();
        }
    }
}

module table_top_joiner_1_split_1() {
    intersection() {
        table_top_joiner_1();

        translate([-300/2 - 77.1, 0, 0])
        union() {
            cube([300, 30, 60], center=true);

            translate([0, 0, 24/2])
            rotate([90, 0, 0])
            chamfered_cube_side(
                304, 15, 30, 2, center=true
            );
        }
    }
}

module table_top_joiner_1_split_2() {
    intersection() {
        table_top_joiner_1();

         translate([300/2 - 77, 0, 0])
        difference() {
            cube([300, 30, 60], center=true);

            translate([-300, 0, 24/2])
            rotate([90, 0, 0])
            chamfered_cube_side(
                304, 15, 30, 2, center=true
            );
        }

        translate([-300/2 + 77, 0, 0])
        union() {
            cube([300, 30, 60], center=true);

            translate([0, 0, 24/2])
            rotate([90, 0, 0])
            chamfered_cube_side(
                304, 15, 30, 2, center=true
            );
        }
    }
}

module table_top_joiner_1_split_3() {
    intersection() {
        table_top_joiner_1();

        translate([400/2 + 77.1, 0, 0])
        difference() {
            cube([400, 30, 60], center=true);

            translate([-400, 0, 24/2])
            rotate([90, 0, 0])
            chamfered_cube_side(
                404, 15, 30, 2, center=true
            );
        }
    }
}

module table_top_joiner_2() {
    difference() {
        union() {
            translate([0, 0, 24/2])
            cube([550, 15, 24], center=true);

            translate([0, 0, 20/2 + 6])
            intersection() {
                chamfered_cube(600, 9.9, 20, 2, center=true);
                cube([550, 40, 60], center=true);
            }
        }

        translate([0, 15/2, 0])
        chamfered_cube(600, 2, 11, 0.9, center=true);

        for(i = [0:9]) {
            translate([-510/2 + i*56.6, -15/2 + 5, 24/2])
            rotate([90, 0, 0])
            _screw_hole();
        }

        for(i = [0:2]) {
            translate([-490/2 + i*94, 0, 24/2])
            _plate_mount_hole();

            translate([490/2 - i*94, 0, 24/2])
            _plate_mount_hole();
        }
    }
}

module table_top_joiner_2_split_1() {
    intersection() {
        table_top_joiner_2();

        translate([-300/2 - 77.1, 0, 0])
        union() {
            cube([300, 30, 60], center=true);

            translate([0, 0, 24/2])
            rotate([90, 0, 0])
            chamfered_cube_side(
                304, 15, 30, 2, center=true
            );
        }
    }
}

module table_top_joiner_2_split_2() {
    intersection() {
        table_top_joiner_2();

        translate([300/2 - 77, 0, 0])
        difference() {
            cube([300, 30, 60], center=true);

            translate([-300, 0, 24/2])
            rotate([90, 0, 0])
            chamfered_cube_side(
                304, 15, 30, 2, center=true
            );
        }

        translate([-300/2 + 77, 0, 0])
        union() {
            cube([300, 30, 60], center=true);

            translate([0, 0, 24/2])
            rotate([90, 0, 0])
            chamfered_cube_side(
                304, 15, 30, 2, center=true
            );
        }
    }
}

module table_top_joiner_2_split_3() {
    intersection() {
        table_top_joiner_2();

        translate([400/2 + 77.1, 0, 0])
        difference() {
            cube([400, 30, 60], center=true);

            translate([-400, 0, 24/2])
            rotate([90, 0, 0])
            chamfered_cube_side(
                404, 15, 30, 2, center=true
            );
        }
    }
}