use <../lib/electric.scad>;
use <../Dollo/NEW_long_ties/include.scad>;


stl_base_path = "../_downloaded/";
spath = str(
    stl_base_path, "Christmas Tree/"
);


//_orig_christmas_tree_twist_1();
//_orig_christmas_tree_out_2();
//_orig_christmas_tree_inset_3();

//debug_christmas_tree_stand_g9();

//christmas_tree_stand_g9();
//christmas_tree_stand_bottom_lid();

//christmas_tree_star();
//christmas_tree_ornament_big();
//christmas_tree_ornament_big(support=true);
//christmas_tree_ornament_medium();
//christmas_tree_ornament_medium(support=true);
//christmas_tree_ornament_small();
//christmas_tree_ornament_small(support=true);

//large_christmas_tree_twist_1();
//large_christmas_tree_out_2();
//large_christmas_tree_inset_3();
//large_christmas_tree_4();

//new_christmas_tree_4();

// WIP
//new_christmas_tree_5();

// no used
//trunk_stand_adapter();


module _orig_christmas_tree_twist_1() {
    translate([-100, 0, 0])
    import(
        str(spath, "Christmas_Tree_Twist_1.stl"),
        convexity=10
    );

    //%cylinder(d=5.5, h=110, $fn=40);
}

module _orig_christmas_tree_out_2() {
    translate([0, 0, 0])
    import(
        str(spath, "Christmas_Tree_Out_2.stl"),
        convexity=10
    );

    //%cylinder(d=5.5, h=110, $fn=40);
}

module _orig_christmas_tree_inset_3() {
    translate([0, 0, 0])
    import(
        str(spath, "Christmas_Tree_Inset_3.stl"),
        convexity=10
    );

    //%cylinder(d=5.5, h=110, $fn=40);
}

module _orig_tree_trunk_texture() {
    translate([0, 0, 65.74])
    import(
        str(spath2, "tree_trunk_texture.stl"),
        convexity=10
    );
}

module debug_large_christmas_tree_twist_1() {
    color("green")
    large_christmas_tree_twist_1();

    color("yellow")
    translate([0, 0, 275])
    rotate([90, 0, 0])
    christmas_tree_star();

    for(i = [0:5]) {
        color("white")
        translate([0, 0, -2])
        rotate([-45, 0, -4 + i*360/6])
        translate([0, -71, 0])
        rotate([55, 180, 0])
        christmas_tree_ornament_big();
    }

    for(i = [0:5]) {
        color("white")
        translate([0, 0, 41])
        rotate([-55, 0, 34 + i*360/6])
        translate([0, -65, 0])
        rotate([55, 180, 0])
        christmas_tree_ornament_medium();
    }

    for(i = [0:5]) {
        color("white")
        translate([0, 0, 131.2])
        rotate([-55, 0, 14 + i*360/6])
        translate([0, -41, 0])
        rotate([55, 180, 0])
        christmas_tree_ornament_small();
    }
}

module debug_christmas_tree_stand_g9() {
    render()
    intersection() {
        christmas_tree_stand_g9();

        translate([0, 200/2, 0])
        cube([200, 200, 200], center=true);
    }

    rotate([0, 0, 45])
    christmas_tree_stand_bottom_lid();

    %translate([0, 0, 52.8])
    mock_g9_lamp_socket();

    %translate([0, 0, 73])
    rotate([0, 0, 80])
    mock_g9_lamp();

    %translate([0, 0, 50])
    rotate([0, 0, -18])
    debug_large_christmas_tree_twist_1();
}

module christmas_tree_stand_g9() {
    //%_orig_tree_trunk_texture();

    difference() {
        union() {
            intersection() {
                hull() {
                    cylinder(d=53, h=1, $fn=10);

                    translate([0, 0, 59])
                    rotate([0, 0, 15])
                    cylinder(d=53, h=1, $fn=10);
                }

                chamfered_cylinder(
                    60, 120, center=true, 9, $fn=50
                );
            }

            intersection() {
                for(i = [0:4])
                rotate([0, 0, 10 + i*360/5]) {
                    hull() {
                        translate([80, 0, 0])
                        sphere(d=15, $fn=10);

                        translate([50, 4, 3])
                        rotate([15, 0, 0])
                        sphere(d=20, $fn=10);
                    }

                    hull() {
                        translate([50, 4, 3])
                        rotate([15, 0, 0])
                        sphere(d=20, $fn=10);

                        translate([10, 4, 33])
                        rotate([30, 0, 0])
                        sphere(d=33, $fn=10);

                        translate([10, 4, 13])
                        rotate([23, 0, 0])
                        sphere(d=23, $fn=10);
                    }
                 }

                 cylinder(d=175, h=45, $fn=50);
             }
        }

        // g9 socket cuts
        translate([0, 0, 60 - 7.2])
        cylinder(d=32, h=20, $fn=40);

        rotate([0, 0, 40])
        translate([0, 17/2, 0])
        cylinder(d=2.7, h=200, center=true, $fn=30);

        rotate([0, 0, 40])
        translate([0, -17/2, 0])
        cylinder(d=2.7, h=200, center=true, $fn=30);

        rotate([0, 0, -40])
        translate([0, 17/2, 20])
        cylinder(d=7.1, h=40, $fn=30);

        rotate([0, 0, -40])
        translate([0, -17/2, 20])
        cylinder(d=7.1, h=40, $fn=30);

        // inner cut
        difference() {
            chamfered_cylinder(
                38, 91, 18.8, center=true, $fn=50
            );

            rotate([0, 0, 45])
            translate([0, 38/2, 12/2 + 3.4])
            rounded_cube_side(
                8, 16, 12, 8, center=true, $fn=30
            );

            rotate([0, 0, 45])
            translate([0, -38/2, 12/2 + 3.4])
            rounded_cube_side(
                8, 16, 12, 8, center=true, $fn=30
            );
        }

        // bottom screw holes
        rotate([0, 0, 45])
        translate([0, 38/2 - 4, 0])
        cylinder(d=2.7, h=15, $fn=30);

        rotate([0, 0, 45])
        translate([0, -38/2 + 4, 0])
        cylinder(d=2.7, h=15, $fn=30);

        translate([0, -15, 8])
        rotate([97, 0, 0])
        cylinder(d=6.5, h=20, $fn=30);

        translate([0, -20, 0])
        cube([4, 20, 10], center=true);

        // tree thread
        difference() {
            translate([0, 0, 50])
            cylinder(d=80, h=20);

            intersection() {
                translate([0, 0, 49])
                v_screw(
                    h=25, screw_d=47, pitch=3.5,
                    depth=0, direction=0, steps=80, chamfer=true
                );

                cylinder(d=46.2, h=200, center=true, $fn=80);
            }

            cylinder(d=43.8, h=200, center=true, $fn=80);
        }
    }
}

module christmas_tree_stand_bottom_lid() {
    difference() {
        cylinder(d=37.5, h=2.8, $fn=50);

        translate([0, 38/2 - 4, 0])
        cylinder(d=3.2, h=20, center=true, $fn=30);

        translate([0, -38/2 + 4, 0])
        cylinder(d=3.2, h=20, center=true, $fn=30);

        translate([0, 38/2 - 4, -4])
        chamfered_cylinder(6.3, 6.4, 1.6, $fn=30);

        translate([0, -38/2 + 4, -4])
        chamfered_cylinder(6.3, 6.4, 1.6, $fn=30);

        rotate([0, 0, -45])
        translate([0, -20, 2.3])
        rotate([30, 0, 0])
        cube([9, 10, 4], center=true);
    }
}

module _large_christmas_tree_center() {
    translate([0, 0, -1])
    cylinder(d=44.2, h=21, $fn=60);

    translate([0, 0, 20])
    cylinder(d1=44.2, d2=12.4, h=221, $fn=60);

    translate([0, 0, 240])
    cylinder(d=12.4, h=50, $fn=60);

    intersection() {
        translate([0, 0, -1])
        v_screw(
            h=15, screw_d=47.4, pitch=3.5,
            depth=0, direction=0, steps=80, chamfer=true
        );

        chamfered_cylinder(
            46.6, 24, 4, center=true, $fn=80
        );
    }
}

module large_christmas_tree_twist_1() {
    //%new_xmas_tree();

    difference() {
        intersection() {
            scale([2.4, 2.4, 2.4])
            _orig_christmas_tree_twist_1();

            cylinder(d=300, h=260);
        }

        _large_christmas_tree_center();

        for(i = [0:5]) {
            translate([0, 0, -2])
            rotate([45, 0, -4 + i*360/6])
            cylinder(d=8, h=300, $fn=30);
        }

        for(i = [0:5]) {
            translate([0, 0, 41])
            rotate([35, 0, -26 + i*360/6])
            cylinder(d=6, h=300, $fn=30);
        }

        for(i = [0:5]) {
            translate([0, 0, 131.2])
            rotate([35, 0, 14 + i*360/6])
            cylinder(d=3.5, h=300, $fn=30);
        }
    }
}

module large_christmas_tree_out_2() {

    difference() {
        intersection() {
            scale([2.4, 2.4, 2.4])
            _orig_christmas_tree_out_2();

            cylinder(d=300, h=260);
        }

        _large_christmas_tree_center();

        for(i = [0:5]) {
            translate([0, 0, 0])
            rotate([45, 0, -25 + i*360/6])
            cylinder(d=8, h=300, $fn=80);
        }

        for(i = [0:5]) {
            translate([0, 0, 43.7])
            rotate([35, 0, -45 + i*360/6])
            cylinder(d=6, h=300, $fn=80);
        }

        for(i = [0:5]) {
            translate([0, 0, 128.2])
            rotate([35, 0, 6 + i*360/6])
            cylinder(d=3.5, h=300, $fn=80);
        }
    }
}

module large_christmas_tree_inset_3() {

    difference() {
        intersection() {
            scale([2.4, 2.4, 2.4])
            _orig_christmas_tree_inset_3();

            cylinder(d=300, h=260);
        }

        _large_christmas_tree_center();

        for(i = [0:5]) {
            translate([0, 0, -2])
            rotate([45, 0, i*360/6])
            cylinder(d=8, h=300, $fn=30);
        }

        for(i = [0:5]) {
            translate([0, 0, 40.7])
            rotate([35, 0, -15 + i*360/6])
            cylinder(d=6, h=300, $fn=30);
        }

        for(i = [0:5]) {
            translate([0, 0, 131.2])
            rotate([35, 0, 15 + i*360/6])
            cylinder(d=3.5, h=300, $fn=30);
        }
    }
}

module large_christmas_tree_4() {

    difference() {
        intersection() {
            scale([2.6, 2.6, 2.4])
            new_christmas_tree_4();

            cylinder(d=300, h=260);
        }

        _large_christmas_tree_center();

        for(i = [0:5]) {
            translate([0, 0, -7])
            rotate([45, 0, 10 + i*360/6])
            cylinder(d=8, h=300, $fn=30);
        }

        for(i = [0:5]) {
            translate([0, 0, 27.7])
            rotate([35, 0, -29 + i*360/6])
            cylinder(d=6, h=300, $fn=30);
        }

        for(i = [0:5]) {
            translate([0, 0, 113.2])
            rotate([35, 0, -10 + i*360/6])
            cylinder(d=3.5, h=300, $fn=30);
        }
    }
}

module new_christmas_tree_4() {
//   %hull()
//   _orig_christmas_tree_twist_1();

    difference() {
        hull() {
            translate([0, 0, 24])
            donut(30.5, 45, $fn=80);

            cylinder(d=54, h=0.1, $fn=80);

            translate([0, 0, 109])
            cylinder(d=5.5, h=1, $fn=80);
        }

        for(i = [0:5])
        rotate([0, 0, i*360/6]) {
            translate([63, 0, 5])
            cube_donut(50, 20, angle=360, rotation=45, $fn=80);

            rotate([0, 0, 10])
            translate([66, 0, 15])
            cube_donut(50, 20, angle=360, rotation=45, $fn=80);

            rotate([0, 0, 20])
            translate([67, 0, 25])
            cube_donut(50, 20, angle=360, rotation=45, $fn=80);

            rotate([0, 0, 30])
            translate([65.5, 0, 35])
            cube_donut(50, 20, angle=360, rotation=45, $fn=80);

            rotate([0, 0, 40])
            translate([62.6, 0, 45])
            cube_donut(50, 20, angle=360, rotation=45, $fn=80);

            rotate([0, 0, 50])
            translate([59.4, 0, 55])
            cube_donut(50, 20, angle=360, rotation=45, $fn=80);

            rotate([0, 0, 60])
            translate([56.1, 0, 65])
            cube_donut(50, 20, angle=360, rotation=45, $fn=80);

            rotate([0, 0, 7])
            translate([52.3, 0, 75])
            cube_donut(50, 20, angle=360, rotation=45, $fn=80);

            rotate([0, 0, 80])
            translate([48, 0, 85])
            cube_donut(50, 20, angle=360, rotation=45, $fn=80);

            rotate([0, 0, 90])
            translate([44, 0, 95])
            cube_donut(50, 20, angle=360, rotation=45, $fn=80);

            rotate([0, 0, 100])
            translate([43, 0, 102])
            cube_donut(50, 20, angle=360, rotation=45, $fn=80);

            rotate([0, 0, 110])
            translate([42, 0, 106])
            cube_donut(50, 20, angle=360, rotation=45, $fn=80);

            rotate([0, 0, 120])
            translate([41.5, 0, 108.5])
            cube_donut(50, 20, angle=360, rotation=45, $fn=80);
        }
    }
}

module new_christmas_tree_5() {
//   %hull()
//   _orig_christmas_tree_twist_1();

    difference() {
        hull() {
            translate([0, 0, 24])
            donut(30.5, 45, $fn=80);

            cylinder(d=54, h=0.1, $fn=80);

            translate([0, 0, 109])
            cylinder(d=5.5, h=1, $fn=80);
        }

        for(i = [0:4])
        rotate([0, 0, i*360/5]) {
            translate([0, 48, 0])
            rotate([0, 20, 0])
            cube_donut(170, 20, angle=360, rotation=45, $fn=80);

            rotate([0, 0, -5])
            translate([0, 42, 20])
            rotate([0, 20, 0])
            cube_donut(170, 20, angle=360, rotation=45, $fn=80);

            rotate([0, 0, -10])
            translate([0, 44, 40])
            rotate([0, 20, 0])
            cube_donut(170, 20, angle=360, rotation=45, $fn=80);

            rotate([0, 0, -15])
            translate([0, 54, 60])
            rotate([0, 20, 0])
            cube_donut(170, 20, angle=360, rotation=45, $fn=80);

            rotate([0, 0, -20])
            translate([0, 61, 80])
            rotate([0, 20, 0])
            cube_donut(170, 20, angle=360, rotation=45, $fn=80);
        }
    }
}

module trunk_stand_adapter() {
    difference() {
        union() {
            intersection() {
                v_screw(
                    h=10, screw_d=47, pitch=3.5,
                    depth=0, direction=0, steps=80, chamfer=false
                );

                chamfered_cylinder(
                    46.2, 10, 1, $fn=80
                );
            }
            chamfered_cylinder(
                43.8, 10, 1, $fn=80
            );

            v_screw(
                h=17, screw_d=32, pitch=2,
                depth=0.6, direction=0, steps=80, chamfer=true
            );
        }

        cylinder(d=27, h=50, center=true, $fn=50);
    }
}
module christmas_tree_star() {
    angle = 360/5;
    h1 = 5;
    h2 = 10;

    union() {
        for(i = [0:4])
        rotate([0, 0, i*angle])
        hull() {
            cylinder(d=10, h=h1, center=true, $fn=30);
            cylinder(d=8, h=h2, center=true, $fn=30);

            translate([0, 22, 0])
            cylinder(d=2, h=h1, center=true,  $fn=20);

            translate([0, 20, 0])
            cylinder(d=1, h=h2, center=true,  $fn=20);

            rotate([0, 0, angle*2])
            translate([0, 22, 0])
            cylinder(d=2, h=h1, center=true,  $fn=20);

            rotate([0, 0, angle*2])
            translate([0, 20, 0])
            cylinder(d=1, h=h2, center=true,  $fn=20);
        }

        intersection() {
            translate([0, 0, 0])
            rotate([90, 0, 0])
            cylinder(d=12, h=40, $fn=30);

            cube([100, 100, 10], center=true);
        }
    }
}

module christmas_tree_ornament_big(support=false) {
    intersection() {
        rotate([35, 0, 0])
        union() {
            translate([0, 0, -2])
            cylinder(d=7.5, h=50, $fn=30);

            translate([0, 1.3, 50])
            sphere(d=12, $fn=30);
        }

        cylinder(d=2000, h=200);
    }

    if(support) {
        difference() {
            translate([0, -33, 36/2])
            cube([10, 8, 36], center=true);

            translate([0, -33.5, 0])
            cube([9, 8, 100], center=true);

            translate([0, -44, 0])
            rotate([-12, 0, 0])
            cube([20, 10, 100], center=true);
        }
    }
}

module christmas_tree_ornament_medium(support=false) {
    intersection() {
        rotate([35, 0, 0])
        union() {
            translate([0, 0, -2])
            cylinder(d=5.5, h=50, $fn=30);

            translate([0, 2, 50])
            sphere(d=10, $fn=30);
        }

        cylinder(d=2000, h=200);
    }

    if(support) {
        difference() {
            translate([0, -33, 38/2])
            cube([10, 8, 38], center=true);

            translate([0, -33.5, 0])
            cube([9, 8, 100], center=true);

            translate([0, -44, 0])
            rotate([-12, 0, 0])
            cube([20, 10, 100], center=true);
        }
    }    
}

module christmas_tree_ornament_small(support=false) {
    intersection() {
        rotate([35, 0, 0])
        union() {
            translate([0, 0, -2])
            cylinder(d=3, h=30, $fn=30);

            translate([0, 1.6, 29.8])
            sphere(d=7, $fn=30);
        }

        cylinder(d=2000, h=200);
    }

    if(support) {
        difference() {
            translate([0, -20.8, 22.2/2])
            cube([10, 8, 22.2], center=true);

            translate([0, -21.3, 0])
            cube([9, 8, 100], center=true);

            translate([0, -30, 0])
            rotate([-12, 0, 0])
            cube([20, 10, 100], center=true);
        }
    } 
}