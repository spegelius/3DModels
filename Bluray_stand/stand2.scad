include <../lib/includes.scad>;

////// VARIABLES //////
slop = 0.15;

////// CONSTANTS //////
angle = 20;
edge = 1.6;

dove_min = 4;
dove_max = 6;
dove_depth = 4;
dove_minus_min = dove_min + slop;
dove_minus_max = dove_max + slop*1.5;
dove_minus_depth = dove_depth + slop*0.8;
beam_width = 18;
back_beam_slot_w = 10;

box_depth_bluray = 15;
box_h_bluray = 172.5;
box_w_bluray = 137.5;

box_depth_dvd = 16;
box_h_dvd = 191;
box_w_dvd = 137.5;

box_depth_cassette = 18.5;
box_h_cassette = 110.5;
box_w_cassette = 71;

// slot_conf
// 0 = left
// 1 = right
// 2 = both
// 3 = none

////// VIEW //////
//mock_bluray_box(texti=true);
//mock_dvd_box(texti=true);
//mock_cassette(texti=true);

//mock_bluray_assembly();
//mock_dvd_assembly();
//mock_cassette_assembly();

//debug_side_beam();
//debug_foot();
//debug_plate();

//view_proper_bluray();
//view_proper_bluray_multi();
//view_proper_dvd();
//view_proper_dvd_multi();
//view_proper_cassette();
//view_proper_cassette_multi();


// BluRay
//foot_bluray();
//foot_middle_bluray();
//foot_left_bluray();
//foot_right_bluray();

//side_beam_bluray(9, 0, brim=true, print=true);  // Right
//side_beam_bluray(6, 0, brim=true, print=true);
//side_beam_bluray(9, 1, brim=true, print=true);  // Left
//side_beam_bluray(6, 1, brim=true, print=true);
//side_beam_bluray(9, 2, brim=true, print=true);  // Middle
//side_beam_bluray(6, 2, brim=true, print=true);

//back_beam_bluray(9, print=true);
//back_beam_bluray(6, print=true);

//plate_bluray(print=true);
//plate_middle_bluray();
//plate_left_bluray();
//plate_right_bluray();


// DVD
//foot_dvd();
//foot_middle_dvd();
//foot_left_dvd();
//foot_right_dvd();

//side_beam_dvd(9, 0, brim=true, print=true);  // Right
//side_beam_dvd(6, 0, brim=true, print=true);
//side_beam_dvd(9, 1, brim=true, print=true);  // Left
//side_beam_dvd(6, 1, brim=true, print=true);
//side_beam_dvd(9, 2, brim=true, print=true);  // Middle
//side_beam_dvd(6, 2, brim=true, print=true);

//back_beam_dvd(9, print=true);
//back_beam_dvd(6, print=true);

//plate_dvd(print=true);
//plate_middle_dvd();
//plate_left_dvd();
//plate_right_dvd();


// Cassette
//foot_cassette();
//foot_middle_cassette();
//foot_left_cassette();
//foot_right_cassette();

//side_beam_cassette(9, 0, brim=true, print=true);  // Right
//side_beam_cassette(6, 0, brim=true, print=true);
//side_beam_cassette(9, 1, brim=true, print=true);  // Left
//side_beam_cassette(6, 1, brim=true, print=true);
//side_beam_cassette(9, 2, brim=true, print=true);  // Middle
//side_beam_cassette(6, 2, brim=true, print=true);

//back_beam_cassette(9, print=true);
//back_beam_cassette(6, print=true);

//plate_cassette(print=true);
//plate_middle_cassette();
//plate_left_cassette();
//plate_right_cassette();


// Common
//end_cap_back();
//end_cap();


test_parts();


////// FUNCTIONS //////
function get_interval(depth) = depth + edge;


////// MODULES //////

module mock_bluray_box(texti=false) {
    cube([13, 135, 171.5], center=true);
    if (texti) {
        color("black")
        translate([-13/2 + 2.8, -135/2 + 0.9, 60])
        rotate([90, 90, 0])
        linear_extrude(1)
        text("Testi Bluray");
    }
}

module mock_dvd_box(texti=false) {
    cube([14, 135, 190], center=true);
    if (texti) {
        color("black")
        translate([-14/2 + 1, -135/2 + 0.9, 60])
        rotate([90, 90, 0])
        linear_extrude(1)
        text("Testi DVD");
    }
}

module mock_cassette(texti=false) {
    cube([17, 69.5, 109], center=true);
    if (texti) {
        color("black")
        translate([-14/2 + 1, -69.5/2 + 0.9, 50])
        rotate([90, 90, 0])
        linear_extrude(1)
        text("Testi cassette");
    }
}

module mock_bluray_assembly() {
    interval = get_interval(box_depth_bluray);
    for (i = [0:17]) {
        translate([0, 0, i*interval/cos(angle)])
        rotate([-angle, 0, 0])
        rotate([0, -90, 0])
        mock_bluray_box(texti=true);
    }
}

module mock_dvd_assembly() {
    interval = get_interval(box_depth_dvd);
    for (i = [0:17]) {
        translate([0, 0, i*interval/cos(angle)])
        rotate([-angle, 0, 0])
        rotate([0, -90, 0])
        mock_dvd_box(texti=true);
    }
}

module mock_cassette_assembly() {
    interval = get_interval(box_depth_cassette);
    for (i = [0:17]) {
        translate([0, 0, i*interval/cos(angle)])
        rotate([-angle, 0, 0])
        rotate([0, -90, 0])
        mock_cassette(texti=true);
    }
}

module debug_side_beam() {
    intersection() {
        side_beam_bluray(6, 2, brim=false);

        translate([100/2, 0, 0])
        cube([100, 100, 300], center=true);
    }

    translate([0, 0, 106.01])
    intersection() {
        side_beam_bluray(6 + 2, 2, brim=true);

        translate([100/2, 0, 0])
        cube([100, 100, 400], center=true);
    }

    translate([0, 10, 253.4])
    intersection() {
        rotate([90, 0, 0])
        end_cap();

        translate([100/2, 0, 0])
        cube([100, 100, 400], center=true);
    }
}

module debug_foot() {
    intersection() {
        //foot_bluray();
        //foot_dvd();
        foot_cassette();

        translate([100/2, 0, 0])
        cube([100, 300, 300], center=true);
    }

    %translate([0, 0, 40.1])
    rotate([-angle, 0, 0])
    cube([300, 300, 1], center=true);
}

module debug_plate() {

    plate_middle_bluray();

    translate([-91.3, 0, 0])
    plate_left_bluray();

    translate([91.3, 0, 0])
    plate_right_bluray();

   
}

module view_proper_bluray() {

    interval = get_interval(box_depth_bluray);
    count = 18;

    foot_bluray();

    translate([0, 96.25, 2.69])
    back_beam_bluray(count);

    translate([
        box_h_bluray/2 + 4.5, 0, interval/cos(angle) + 20.23
    ])
    side_beam_bluray(count, 0);

    translate([
        -box_h_bluray/2 - 4.5, 0, interval/cos(angle) + 20.23
    ])
    side_beam_bluray(count, 1);

    translate([0, 96.25 + 10.5, 0.98])
    plate_bluray();

    translate([
        0, 96.25 + 10.5, 0.99 + interval/cos(angle) * count
    ])
    plate_bluray();

    translate([
        35/2, 98.25, 3.7 + interval/cos(angle) * count
    ])
    rotate([0, -90, 0])
    end_cap_back();

    translate([
        -box_h_bluray/2 - 4.5, 10,
        interval/cos(angle) * count + 43.98
    ])
    rotate([90, 0, 0])
    end_cap();

    translate([
        box_h_bluray/2 + 4.5, 10,
        interval/cos(angle) * count + 43.98
    ])
    rotate([90, 0, 0])
    end_cap();

    %translate([0, 28.7, 38.5])
    mock_bluray_assembly();

//    %cylinder(d=200, h=376);
}

module view_proper_bluray_multi() {

    interval = get_interval(box_depth_bluray);
    count = 18;

    foot_middle_bluray();

    translate([-box_h_bluray/2 - 5, 0, 0])
    foot_left_bluray();

    translate([box_h_bluray/2 + 5, 0, 0])
    foot_right_bluray();

    translate([box_h_bluray/2 + 5, 96.25, 2.69])
    back_beam_bluray(count);

    translate([-box_h_bluray/2 - 5, 96.25, 2.69])
    back_beam_bluray(count);

    translate([
        box_h_bluray + 9.5, 0, interval/cos(angle) + 20.23
    ])
    side_beam_bluray(count, 0);

    translate([
        -box_h_bluray - 9.5, 0, interval/cos(angle) + 20.23
    ])
    side_beam_bluray(count, 1);

    translate([
        0, 0, interval/cos(angle) + 19.96
    ])
    side_beam_bluray(count, 2);

    translate([-box_h_bluray/2 - 5, 96.25 + 10.5, 0.98])
    rotate([-angle, 0, 0])
    plate_left_bluray();

    translate([box_h_bluray/2 + 5, 96.25 + 10.5, 0.98])
    rotate([-angle, 0, 0])
    plate_right_bluray();

    translate([0, 96.25 + 10.5, 0.98])
    rotate([-angle, 0, 0])
    plate_middle_bluray();

    translate([-box_h_bluray/2 - 5, 96.25 + 10.5, 0.98 + interval/cos(angle) * count])
    rotate([-angle, 0, 0])
    plate_left_bluray();

    translate([box_h_bluray/2 + 5, 96.25 + 10.5, 0.98 + interval/cos(angle) * count])
    rotate([-angle, 0, 0])
    plate_right_bluray();

    translate([0, 96.25 + 10.5, 0.98 + interval/cos(angle) * count])
    rotate([-angle, 0, 0])
    plate_middle_bluray();

    translate([
        35/2 + box_h_bluray/2 + 5, 98.25, 3.7 + interval/cos(angle) * count
    ])
    rotate([0, -90, 0])
    end_cap_back();

    translate([
        35/2 - box_h_bluray/2 - 5, 98.25, 3.7 + interval/cos(angle) * count
    ])
    rotate([0, -90, 0])
    end_cap_back();

    translate([
        -box_h_bluray - 9.5, 10,
        interval/cos(angle) * count + 43.98
    ])
    rotate([90, 0, 0])
    end_cap();

    translate([
        box_h_bluray + 9.5, 10,
        interval/cos(angle) * count + 43.98
    ])
    rotate([90, 0, 0])
    end_cap();

    translate([
        0, 10,
        interval/cos(angle) * count + 43.98
    ])
    rotate([90, 0, 0])
    end_cap();

    %translate([box_h_bluray/2 + 5, 28.7, 38.5])
    mock_bluray_assembly();

    %translate([-box_h_bluray/2 - 5, 28.7, 38.5])
    mock_bluray_assembly();

//    %cylinder(d=200, h=376);
}

module view_proper_dvd() {

    interval = get_interval(box_depth_dvd);
    count = 18;

    foot_dvd();

    translate([0, 96.25, 2.69])
    back_beam_dvd(count);

    translate([
        box_h_dvd/2 + 4.5, 0, interval/cos(angle) + 19.19
    ])
    side_beam_dvd(count, 0);

    translate([
        -box_h_dvd/2 - 4.5, 0, interval/cos(angle) + 19.19
    ])
    side_beam_dvd(count, 1);

    translate([0, 96.25 + 10.5, 0.98])
    plate_dvd();

    translate([
        0, 96.25 + 10.5, 0.98 + interval/cos(angle) * count
    ])
    plate_dvd();

    translate([
        35/2, 98.25, 3.7 + interval/cos(angle) * count
    ])
    rotate([0, -90, 0])
    end_cap_back();

    translate([
        -box_h_dvd/2 - 4.5, 10,
        interval/cos(angle) * count + 43.94
    ])
    rotate([90, 0, 0])
    end_cap();

    translate([
        box_h_dvd/2 + 4.5, 10,
        interval/cos(angle) * count + 43.94
    ])
    rotate([90, 0, 0])
    end_cap();

    %translate([0, 28.5, 39.3])
    mock_dvd_assembly();

//    %cylinder(d=200, h=376);
}

module view_proper_dvd_multi() {

    interval = get_interval(box_depth_dvd);
    count = 18;

    foot_middle_dvd();

    translate([-box_h_dvd/2 - 5, 0, 0])
    foot_left_dvd();

    translate([box_h_dvd/2 + 5, 0, 0])
    foot_right_dvd();

    translate([box_h_dvd/2 + 5, 96.25, 2.69])
    back_beam_dvd(count);

    translate([-box_h_dvd/2 - 5, 96.25, 2.69])
    back_beam_dvd(count);

    translate([
        box_h_dvd + 9.5, 0, interval/cos(angle) + 19.19
    ])
    side_beam_dvd(count, 0);

    translate([
        -box_h_dvd - 9.5, 0, interval/cos(angle) + 19.19
    ])
    side_beam_dvd(count, 1);

    translate([
        0, 0, interval/cos(angle) + 19.19
    ])
    side_beam_dvd(count, 2);

    translate([-box_h_dvd/2 - 5, 96.25 + 10.5, 0.98])
    rotate([-angle, 0, 0])
    plate_left_dvd();

    translate([box_h_dvd/2 + 5, 96.25 + 10.5, 0.98])
    rotate([-angle, 0, 0])
    plate_right_dvd();

    translate([0, 96.25 + 10.5, 0.98])
    rotate([-angle, 0, 0])
    plate_middle_dvd();

    translate([-box_h_dvd/2 - 5, 96.25 + 10.4, 0.98 + interval/cos(angle) * count])
    rotate([-angle, 0, 0])
    plate_left_dvd();

    translate([box_h_dvd/2 + 5, 96.25 + 10.4, 0.98 + interval/cos(angle) * count])
    rotate([-angle, 0, 0])
    plate_right_dvd();

    translate([0, 96.25 + 10.4, 0.98 + interval/cos(angle) * count])
    rotate([-angle, 0, 0])
    plate_middle_dvd();

    translate([
        35/2 + box_h_dvd/2 + 5, 98.25, 3.7 + interval/cos(angle) * count
    ])
    rotate([0, -90, 0])
    end_cap_back();

    translate([
        35/2 - box_h_dvd/2 - 5, 98.25, 3.7 + interval/cos(angle) * count
    ])
    rotate([0, -90, 0])
    end_cap_back();

    translate([
        -box_h_dvd - 9.5, 10,
        interval/cos(angle) * count + 43.94
    ])
    rotate([90, 0, 0])
    end_cap();

    translate([
        box_h_dvd + 9.5, 10,
        interval/cos(angle) * count + 43.94
    ])
    rotate([90, 0, 0])
    end_cap();

    translate([
        0, 10,
        interval/cos(angle) * count + 43.94
    ])
    rotate([90, 0, 0])
    end_cap();

    %translate([box_h_dvd/2 + 4, 28.5, 39.3])
    mock_dvd_assembly();

    %translate([-box_h_dvd/2 - 4, 28.5, 39.3])
    mock_dvd_assembly();
//    %cylinder(d=200, h=376);
}

module view_proper_cassette() {

    interval = get_interval(box_depth_cassette);
    count = 18;

    foot_cassette();

    translate([0, 49.7, 2.69])
    back_beam_cassette(count);

    translate([
        box_h_cassette/2 + 4.5, 0, interval/cos(angle) - 0.43
    ])
    side_beam_cassette(count, 0);

    translate([
        -box_h_cassette/2 - 4.5, 0, interval/cos(angle) - 0.43
    ])
    side_beam_cassette(count, 1);

    translate([0, 49.7 + 10.5, 0.98])
    plate_cassette();

    translate([
        0, 49.7 + 10.5, 0.98 + interval/cos(angle) * count
    ])
    plate_cassette();

    translate([
        35/2, 51.7, 3.7 + interval/cos(angle) * count
    ])
    rotate([0, -90, 0])
    end_cap_back();

    translate([
        -box_h_cassette/2 - 4.5, 10,
        interval/cos(angle) * count + 27
    ])
    rotate([90, 0, 0])
    end_cap();

    translate([
        box_h_cassette/2 + 4.5, 10,
        interval/cos(angle) * count + 27
    ])
    rotate([90, 0, 0])
    end_cap();

    %translate([0, 12.9, 29.2])
    mock_cassette_assembly();

//    %cylinder(d=200, h=376);
}

module view_proper_cassette_multi() {

    interval = get_interval(box_depth_cassette);
    count = 18;

    foot_middle_cassette();

    translate([-box_h_cassette/2 - 5, 0, 0])
    foot_left_cassette();

    translate([box_h_cassette/2 + 5, 0, 0])
    foot_right_cassette();

    translate([box_h_cassette/2 + 5, 49.7, 2.69])
    back_beam_cassette(count);

    translate([-box_h_cassette/2 - 5, 49.7, 2.69])
    back_beam_cassette(count);

    translate([
        box_h_cassette + 9.5, 0, interval/cos(angle) - 0.43
    ])
    side_beam_cassette(count, 0);

    translate([
        -box_h_cassette - 9.5, 0, interval/cos(angle) - 0.43
    ])
    side_beam_cassette(count, 1);

    translate([
        0, 0, interval/cos(angle) - 0.43
    ])
    side_beam_cassette(count, 2);

    translate([-box_h_cassette/2 - 5, 49.7 + 10.5, 0.98])
    rotate([-angle, 0, 0])
    plate_left_cassette();

    translate([box_h_cassette/2 + 5, 49.7 + 10.5, 0.98])
    rotate([-angle, 0, 0])
    plate_right_cassette();

    translate([0, 49.7 + 10.5, 0.98])
    rotate([-angle, 0, 0])
    plate_middle_cassette();

    translate([-box_h_cassette/2 - 5, 49.7 + 10.4, 0.98 + interval/cos(angle) * count])
    rotate([-angle, 0, 0])
    plate_left_cassette();

    translate([box_h_cassette/2 + 5, 49.7 + 10.4, 0.98 + interval/cos(angle) * count])
    rotate([-angle, 0, 0])
    plate_right_cassette();

    translate([0, 49.7 + 10.4, 0.98 + interval/cos(angle) * count])
    rotate([-angle, 0, 0])
    plate_middle_cassette();

    translate([
        35/2 + box_h_cassette/2 + 5, 51.7, 3.7 + interval/cos(angle) * count
    ])
    rotate([0, -90, 0])
    end_cap_back();

    translate([
        35/2 - box_h_cassette/2 - 5, 51.7, 3.7 + interval/cos(angle) * count
    ])
    rotate([0, -90, 0])
    end_cap_back();

    translate([
        -box_h_cassette - 9.5, 10,
        interval/cos(angle) * count + 27
    ])
    rotate([90, 0, 0])
    end_cap();

    translate([
        box_h_cassette + 9.5, 10,
        interval/cos(angle) * count + 27
    ])
    rotate([90, 0, 0])
    end_cap();

    translate([
        0, 10,
        interval/cos(angle) * count + 27
    ])
    rotate([90, 0, 0])
    end_cap();

    %translate([box_h_cassette/2 + 4, 2.2, 29.2])
    mock_cassette_assembly();

    %translate([-box_h_cassette/2 - 4, 2.2, 29.2])
    mock_cassette_assembly();
//    %cylinder(d=200, h=376);
}

module _dovetail_minus(h) {
    dovetail(dove_minus_max, dove_minus_min, dove_minus_depth, h);
}

module _dovetail(h) {
    intersection() {
        dovetail(dove_max, dove_min, dove_depth, h);

        scale([0.8, 1, 1])
        cylinder(d=10, h=200, center=true, $fn=40);
    }
}

module _long_sphere(d, h) {
    intersection() {
        scale([1.5, 1, 0.4])
        sphere(d=d, $fn=80);

        cube([h, d*2, d*2], center=true);
    }
}

module _side_clip_male() {
    intersection(){
        translate([0, 0, edge/2])
        difference() {
            _long_sphere(d=8, h=5, $fn=40);
            cube([5, 2, 4], center=true);
        }
        translate([-20/2, -20/2, 0])
        cube([20, 20, edge]);
    }
}

module _side_clip_female() {
    translate([0, 0, edge/2])
    _long_sphere(d=8, h=5 + slop, $fn=40);
}

module _side_beam_beam(h) {
    intersection() {
        translate([0, 0, h/2])
        rotate([0, 0, 45])
        cube([30, 30, h], center=true);

        translate([0, -5, h/2])
        cube([beam_width, 30, h], center=true);
    }
}

// slot_conf
// 0 = left
// 1 = right
// 2 = both
// 3 = none
module _side_beam(
    count, box_depth, box_h, box_w, slot_conf=0, brim=false, print=false
) {

    interval = get_interval(box_depth);
    h = (count + 2)*interval;
    base = box_depth + 2;
    //base = 15;
    
    module slots() {
        translate([0, 10, 0])
        rotate([-angle, 0, 0])
        for (i = [0:count - 1]) {
            translate([0, 0, box_depth/2 + i*interval])
            cube([10, 500, box_depth + 0.01], center=true);
        }
    }

    module _do_side_beam() {
        difference() {
            _side_beam_beam(h);
            
            if (slot_conf != 3 && slot_conf != 0) {
                translate([beam_width/2 - 4.5 + 10/2, 0, 0])
                slots();
            }
            
            if (slot_conf != 3 && slot_conf != 1) {
                translate([-beam_width/2 + 4.5 - 10/2, 0, 0])
                slots();
            }

            translate([0, 10, 0])
            rotate([-angle, 0, 0])
            translate([0, 0, -40/2])
            cube([30, 500, 40], center=true);

            translate([0, 10, 0])
            rotate([-angle, 0, 0])
            translate([
                0, 0, count*interval + 40/2 - edge
            ])
            cube([30, 500, 40], center=true);

            translate([0, 9.99, 0])
            rotate([-angle, 0, 0])
            translate([0, 30/2 - 11.4, 0])
            rotate([90, 0, 0])
            _dovetail_minus(30);
        }

        intersection () {
            translate([0, 10, (count*interval)/cos(angle)])
            rotate([-angle, 0, 0])
            translate([0, 25/2 - 13.65, 0]) {
                rotate([90, 0, 0])
                _dovetail(25);

                translate([0, -25/2, -edge/2])
                chamfered_cube_side(
                    dove_max, 25, edge, 0.5, center=true
                );
            }

            translate([0, -5, 0])
            cube([12, 30, h*3], center=true);
        }

        if (brim) {
            translate([0, 10, (count*interval)/cos(angle) + 1])
            rotate([90, 0, 0])
            cylinder(d=10, h=0.2);
        }
    }

    if (print) {
        translate([0, 0, 30/2 - 5])
        rotate([-90, 0, 0])
        _do_side_beam();
    } else {
        _do_side_beam();
    }
}

module _back_beam_beam(h) {
    intersection() {
        rotate([0, 0, 45])
        cylinder(d=40, h=h, $fn=40);

        translate([0, -5, h/2])
        cube([35, 31, h], center=true);
    }
}

module _back_beam(count, box_depth, box_h, box_w, slots=true, brim=false, print=false) {

    interval = get_interval(box_depth);
    h = (count + 2)*interval;
    base = cos(angle)*14 + 4;

    module _do_back_beam() {
        difference() {
            _back_beam_beam(h);

            if (slots) {
                translate([0, 10.5, 0])
                for (i = [0:count - 1]) {

                    translate([
                        0, 0,
                        i*interval/cos(angle)
                    ])
                    rotate([-angle, 0, 0])
                    translate([0, -30.6, box_depth/2])
                    cube([50, 25, box_depth + 0.05], center=true);
                }
            }

            translate([0, 10.5, 0])
            rotate([-angle, 0, 0])
            translate([0, -7.58, 0])
            translate([-35/2, 0, 0])
            rotate([90, 0, 90])
            _dovetail_minus(35);

            translate([0, 10.5, 0])
            rotate([-angle, 0, 0])
            translate([0, 0, -40/2])
            cube([50, 500, 40], center=true);

            translate([0, 10.5, 0])
            rotate([-angle, 0, 0])
            translate([
                0, 0, count*interval + 40/2 - edge
            ])
            cube([50, 500, 40], center=true);
        }

        translate([
            0, 10.5, count*interval/cos(angle)
        ])
        rotate([-angle, 0, 0]) {
            translate([0, -7.58, 0]) {
                translate([-35/2 + 4, 0, 0])
                rotate([90, 0, 90])
                _dovetail(10);

                translate([-35/2 + 4, -dove_max/2, -edge - 0.01])
                chamfered_cube_side(
                    back_beam_slot_w, dove_max, edge + 0.01, 0.5
                );

                translate([35/2 - 14, 0, 0])
                rotate([90, 0, 90])
                _dovetail(10);

                translate([35/2 - 14, -dove_max/2, -edge - 0.01])
                chamfered_cube_side(
                    back_beam_slot_w, dove_max, edge + 0.01, 0.5
                );
            }
        }
    }

    if (print) {
        translate([0, 0, 35/2])
        rotate([0, 90, 0])
        _do_back_beam();
    } else {
        _do_back_beam();
    }
}

module _plate_back_hole() {
    union() {
        cube([
            back_beam_slot_w + slop, dove_minus_max + slop, edge + 0.1
        ]);

        hull() {
            cube([
                back_beam_slot_w + slop, dove_minus_max + slop, 0.3
            ]);

            translate([-1/2, -1/2, -1.3])
            cube([
                back_beam_slot_w + slop + 1, dove_minus_max + slop + 1, 1
            ]);
        }

        hull() {
            translate([0, 0, edge - 0.3])
            cube([
                back_beam_slot_w + slop, dove_minus_max + slop, 0.3
            ]);

            translate([-1/2, -1/2, edge + 0.3])
            cube([
                back_beam_slot_w + slop + 1, dove_minus_max + slop + 1, 1
            ]);
        }
    }
}

module _plate_front_hole() {
    union() {
        cube([
            dove_minus_max + slop, 25 + slop, edge
        ], center=true);

        hull() {
            translate([0, 0, -edge/2])
            cube([
                dove_minus_max + slop, 25 + slop, 0.6
            ], center=true);

            translate([0, 0, -edge/2 - 1/2 - 0.2])
            cube([
                dove_minus_max + slop + 1, 25 + slop + 1, 1
            ], center=true);
        }

        hull() {
            translate([0, 0, edge/2])
            cube([
                dove_minus_max + slop, 25 + slop, 0.6
            ], center=true);

            translate([0, 0, edge/2 + 1/2 + 0.2])
            cube([
                dove_minus_max + slop + 1, 25 + slop + 1, 1
            ], center=true);
        }
    }
}



module _plate(box_h, box_w, print=false) {
    h = 50;
    center = 60;
    f_depth = box_w*0.7;

    module _do_plate() {
        difference() {
            intersection() {
                translate([0, -10.5, 0])
                union() {
                    hull() {
                        translate([0, 0, 0])
                        _back_beam_beam(h);

                        translate([0, -f_depth*0.66, 0])
                        cylinder(d=35, h=h);
                    }

                    hull() {
                        translate([-box_h/2 - 4.5, -f_depth, 0])
                        _side_beam_beam(h);

                        translate([0, -f_depth*0.66, 0])
                        cylinder(d=35, h=h);
                    }

                    hull() {
                        translate([box_h/2 + 4.5, -f_depth, 0])
                        _side_beam_beam(h);

                        translate([0, -f_depth*0.66, 0])
                        cylinder(d=35, h=h);
                    }
                }
                translate([0, 0, edge/cos(angle)/2])
                rotate([-angle, 0, 0])
                cube([box_h + 60, 400, edge], center=true);
            }

            offset = cos(angle)*(15.5 + 4.5);
            z_pos = sin(angle)*(15.5 + 4.5) + tan(angle)*(26 - offset) + (edge)/cos(angle) - 0.01;
            echo(offset);

            translate([0, -15.5 - 10.5, z_pos])
            rotate([-angle, 0, 0])
            translate([0, 15.5 + 4.5, 0]) {
                translate([-35/2 + 4, -dove_minus_max/2, -edge])
                _plate_back_hole();

                translate([35/2 - 14, -dove_minus_max/2, -edge])
                _plate_back_hole();
            }

            z_pos_2 = tan(angle)*(10.5 + f_depth) + edge/cos(angle);

            translate([-box_h/2 - 4.5, -f_depth - 10.5, z_pos_2])
            rotate([-angle, 0, 0])
            translate([0, -3, -edge/2])
            _plate_front_hole();

            translate([box_h/2 + 4.5, -f_depth - 10.5, z_pos_2])
            rotate([-angle, 0, 0])
            translate([0, -3, -edge/2])
            _plate_front_hole();
        }
    }

    if (print) {
        rotate([angle, 0, 0])
        _do_plate();
    } else {
        _do_plate();
    }
}

module _split_plate(box_h, box_w, right=true) {
    intersection() {
        rotate([angle, 0, 0])
        _plate(box_h, box_w);

        if (right) {
            union() {
                translate([0, -400, 0])
                cube([400, 400, edge + 1]);

                hull() {
                     translate([2/2 - 0.6, -400/2, 0.2/2 + 0.8])
                     cube([2, 400, 0.2], center=true);

                     translate([2/2, -400/2, edge/2])
                     cube([2, 400, 1.6], center=true);

                }
            }
        } else {
            difference() {
                translate([-400, -400, 0])
                cube([400, 400, edge + 1]);

                hull() {
                     translate([2/2 - 0.6, -400/2, 0.2/2 + 0.8])
                     cube([2, 400, 0.2], center=true);

                     translate([2/2, -400/2, edge/2])
                     cube([2, 400, 1.6], center=true);
                }
            }
        }
    }
}

module _plate_right(box_h, box_w) {
    f_depth = box_w*0.7;
    center = f_depth*0.66;

    union() {
        _split_plate(box_h, box_w, right=true);

        translate([-5/2, -10.5 - center - 10, 0])
        _side_clip_male();

        if (box_w > 100) {
            translate([-5/2, -10.5 - f_depth*0.44, 0])
            _side_clip_male();
        }

        translate([-5/2, -10.5 - 8, 0])
        _side_clip_male();
    }
}

module _plate_left(box_h, box_w) {
    f_depth = box_w*0.7;
    center = f_depth*0.66;

    difference() {
        _split_plate(box_h, box_w, right=false);

        translate([-5/2, -10.5 - center - 10, 0])
        _side_clip_female();

        if (box_w > 100) {
            translate([-5/2, -10.5 - f_depth*0.44, 0])
            _side_clip_female();
        }

        translate([-5/2, -10.5 - 8, 0])
        _side_clip_female();
    }
}

module _plate_middle(box_h, box_w) {
    
    union() {
        translate([-box_h/2 - 5, 0, 0])
        _plate_right(box_h, box_w);

        translate([box_h/2 + 5, 0, 0])
        _plate_left(box_h, box_w);
    }
}

module _foot(box_depth, box_h, box_w) {
    interval = get_interval(box_depth);
    count = 4;
    b_h = count*interval/cos(angle);
    f_depth = box_w*0.7;

    intersection() {
        union() {
            translate([0, f_depth, -b_h + 2.68])
            _back_beam(count, box_depth, box_h, box_w, false);

            translate([box_h/2 + 4.5, 0, -b_h + 2.68 + (f_depth + 0.5)*tan(angle)])
            _side_beam(count, box_depth, box_h, box_w, 3, brim=false);

            translate([-box_h/2 - 4.5, 0, -b_h + 2.68 + (f_depth + 0.5)*tan(angle)])
            _side_beam(count, box_depth, box_h, box_w, 3, brim=false);
        }

        translate([0, 0, 100/2])
        cube([box_h + 40, 220, 100], center=true);
    }

    h = 7;
    center = 60;

    translate([0, f_depth, 0])
    intersection() {
        union() {
            hull() {
                translate([0, -12.5, 0])
                _back_beam_beam(h);

                translate([0, -f_depth*0.66, 0])
                cylinder(d1=35, h=10);
            }

            hull() {
                translate([-box_h/2 - 4.5, -f_depth, 0])
                _side_beam_beam(h);

                translate([0, -f_depth*0.66, 0])
                cylinder(d1=35, h=10);
            }

            hull() {
                translate([box_h/2 + 4.5, -f_depth, 0])
                _side_beam_beam(h);

                translate([0, -f_depth*0.66, 0])
                cylinder(d1=35, h=10);
            }
        }
        difference() {
            cube([box_h + 60, 300, 14], center=true);

            translate([0, 30, 0])
            rotate([-angle, 0, 0])
            cube([box_h + 60, 400, 14], center=true);
        }
    }
}

module _split_foot(box_depth, box_h, box_w) {
    intersection() {
        _foot(box_depth, box_h, box_w);

        translate([0, -80, 0])
        cube([200, 200, 200]);
    }
}

module _foot_right(box_depth, box_h, box_w) {
    f_depth = box_w*0.7;
    center = f_depth*0.66;

    union() {
        _split_foot(box_depth, box_h, box_w);

        translate([-5/2, f_depth - center - 8, 0])
        _side_clip_male();

        if (box_w > 100) {
            translate([-5/2, f_depth - center/2 - 5, 0])
            _side_clip_male();
        }

        translate([-5/2, f_depth - 4, 0])
        _side_clip_male();
    }
}

module _foot_left(box_depth, box_h, box_w) {
    f_depth = box_w*0.7;
    center = f_depth*0.66;

    difference() {
        mirror([1, 0, 0])
        _split_foot(box_depth, box_h, box_w);

        translate([-5/2, f_depth - center - 8, 0])
        _side_clip_female();

        if (box_w > 100) {
            translate([-5/2, f_depth - center/2 - 5, 0])
            _side_clip_female();
        }

        translate([-5/2, f_depth - 4, 0])
        _side_clip_female();
    }
}

module _foot_middle(box_depth, box_h, box_w) {
    
    union() {
        translate([-box_h/2 - 5, 0, 0])
        _foot_right(box_depth, box_h, box_w);

        translate([box_h/2 + 5, 0, 0])
        _foot_left(box_depth, box_h, box_w);
    }
}


module end_cap_back() {
    intersection() {
        translate([-1, -2, 35/2])
        rotate([0, 90, 0])
        _back_beam(2, 15, 100, 100);

        cylinder(d=20, h=35, $fn=40);
    }
}

module end_cap() {
    intersection() {
        translate([0, -6, 10])
        rotate([-90, 0, 0])
        _side_beam(2, 15, 100, 100, slot_conf=3);

        rotate([-angle, 0, 0])
        translate([0, -6, 0])
        cylinder(d=20, h=80, center=true, $fn=40);
    }
}

module side_beam_bluray(count, slot_conf=0, brim=false, print=false) {
    _side_beam(
        count,
        box_depth_bluray,
        box_h_bluray,
        box_w_bluray,
        slot_conf=slot_conf,
        brim=brim,
        print=print
    );
}

module side_beam_dvd(count, slot_conf=0, brim=false, print=false) {
    _side_beam(
        count,
        box_depth_dvd,
        box_h_dvd,
        box_w_dvd,
        slot_conf=slot_conf,
        brim=brim,
        print=print
    );
}

module side_beam_cassette(count, slot_conf=0, brim=false, print=false) {
    _side_beam(
        count,
        box_depth_cassette,
        box_h_cassette,
        box_w_cassette,
        slot_conf=slot_conf,
        brim=brim,
        print=print
    );
}

module back_beam_bluray(count, slots=true, print=false) {
    _back_beam(
        count,
        box_depth_bluray,
        box_h_bluray,
        box_w_bluray,
        slots=slots,
        print=print
    );
}

module back_beam_dvd(count, slots=true, print=false) {
    _back_beam(
        count,
        box_depth_dvd,
        box_h_dvd,
        box_w_dvd,
        slots=slots,
        print=print
    );
}

module back_beam_cassette(count, slots=true, print=false) {
    _back_beam(
        count,
        box_depth_cassette,
        box_h_cassette,
        box_w_cassette,
        slots=slots,
        print=print
    );
}

module plate_bluray(print=false) {
    _plate(box_h_bluray, box_w_bluray, print=print);
}

module plate_left_bluray() {
    _plate_left(box_h_bluray, box_w_bluray);
}

module plate_right_bluray() {
    _plate_right(box_h_bluray, box_w_bluray);
}

module plate_middle_bluray() {
    _plate_middle(box_h_bluray, box_w_bluray);
}

module plate_dvd(print=false) {
    _plate(box_h_dvd, box_w_dvd, print=print);
}

module plate_left_dvd() {
    _plate_left(box_h_dvd, box_w_dvd);
}

module plate_right_dvd() {
    _plate_right(box_h_dvd, box_w_dvd);
}

module plate_middle_dvd() {
    _plate_middle(box_h_dvd, box_w_dvd);
}

module plate_cassette(print=false) {
    _plate(box_h_cassette, box_w_cassette, print=print);
}

module plate_left_cassette() {
    _plate_left(box_h_cassette, box_w_cassette);
}

module plate_right_cassette() {
    _plate_right(box_h_cassette, box_w_cassette);
}

module plate_middle_cassette() {
    _plate_middle(box_h_cassette, box_w_cassette);
}

module foot_bluray() {
    _foot(box_depth_bluray, box_h_bluray, box_w_bluray);
}

module foot_middle_bluray() {
    _foot_middle(box_depth_bluray, box_h_bluray, box_w_bluray);
}

module foot_left_bluray() {
    _foot_left(box_depth_bluray, box_h_bluray, box_w_bluray);
}

module foot_right_bluray() {
    _foot_right(box_depth_bluray, box_h_bluray, box_w_bluray);
}

module foot_dvd() {
    _foot(box_depth_dvd, box_h_dvd, box_w_dvd);
}

module foot_middle_dvd() {
    _foot_middle(box_depth_dvd, box_h_dvd, box_w_dvd);
}

module foot_left_dvd() {
    _foot_left(box_depth_dvd, box_h_dvd, box_w_dvd);
}

module foot_right_dvd() {
    _foot_right(box_depth_dvd, box_h_dvd, box_w_dvd);
}

module foot_cassette() {
    _foot(box_depth_cassette, box_h_cassette, box_w_cassette);
}

module foot_middle_cassette() {
    _foot_middle(box_depth_cassette, box_h_cassette, box_w_cassette);
}

module foot_left_cassette() {
    _foot_left(box_depth_cassette, box_h_cassette, box_w_cassette);
}

module foot_right_cassette() {
    _foot_right(box_depth_cassette, box_h_cassette, box_w_cassette);
}

module test_parts() {
    
    intersection() {
        translate([0, 14, 0])
        plate_right_bluray();

        cube([20, 20, 2]);
    }

    translate([20, 20, 0])
    intersection() {
        translate([-83, 133, 0])
        plate_right_bluray();

        cube([20, 32, 2]);
    }

    translate([17, 0, 0])
    intersection() {
        translate([10, 92, 0])
        plate_right_bluray();

        cube([20, 15, 2]);
    }

    translate([41, 0, 0])
    intersection() {
        translate([10, 92, 0])
        plate_left_bluray();

        cube([20, 15, 2]);
    }

    translate([-17, 0, 0])
    intersection () {
        translate([-30, 3, 35/2])
        rotate([0, 90, 0])
        back_beam_bluray(2);

        cube([15, 20, 18]);
    }

    translate([-35, 0, 0])
    intersection() {
        translate([2, 5, 35/2])
        rotate([0, 90, 0])
        back_beam_bluray(2);

        rotate([0, 0, angle])
        cube([15, 20, 18]);
    }
    
    translate([11, 14, 30/2 - 5])
    intersection() {
        #translate([0, 2.8, 0])
        rotate([-90, 0, 0])
        side_beam_bluray(2, true);

        rotate([-angle, 0, 0])
        cube([20, 40, 55], center=true);
    }
    
    translate([-5, 19, 30/2 - 5])
    intersection() {
        translate([0, -30, 0])
        rotate([-90, 0, 0])
        side_beam_bluray(2, brim=true);

        translate([0, 10, -5])
        rotate([-angle, 0, 0])
        cube([20, 20, 60], center=true);
    }
}

