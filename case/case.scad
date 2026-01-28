$fn = 50;

width = 60;
depth = 100;
wall_thickness = 2;
base_thickness = 2;

pcb_width = 53;
pcb_length = 95;
pcb_thickness = 1.6;
pcb_lone_bolt_x_offset = pcb_width - (5 * 2);
pcb_lone_bolt_y_offset = 44.5 - 50.5;
pcb_bolt_x_spacing = pcb_width - (2.5 * 2);
pcb_bolt_y_spacing = pcb_length - (7.5 * 2);
pcb_bolt_hole_size = 3.2;
pcb_standoff_height = 3;
pcb_standoff_diameter = 8;
// pcb_offset = 10;
pcb_offset = 0;

height = base_thickness + pcb_standoff_height // case standoff
		 + 1.6								  // adapter PCB thickenss
		 + 7								  // Brass standoff
		 + 1								  // RF PCB thickness
		 + 5;								  // Brass standoff

corner_radius = 2.5;
// inner_corner_r = corner_radius-(wall_thickness/2);
inner_corner_r = corner_radius / 2;

module box() {
	difference() {

		union() {
			difference() {
				translate([ 0, 0, height / 2 + corner_radius ]) minkowski() {
					cube([ width - corner_radius - corner_radius, depth - corner_radius - corner_radius, height ],
						 center = true);
					sphere(r = corner_radius);
				}

				// Slice off top
				translate([ 0, 0, height + 5 ]) cube([ width + 1, depth, 10 ], center = true);

				// Hollow out
				translate([ 0, 0, height / 2 + inner_corner_r + base_thickness ]) minkowski() {
					cube(
						[
							width - wall_thickness - wall_thickness - inner_corner_r - inner_corner_r,
							depth - wall_thickness - wall_thickness - inner_corner_r - inner_corner_r,
							height
						],
						center = true);
					sphere(r = inner_corner_r);
				}
			}

			// PCB Standoffs
			translate([ -pcb_bolt_x_spacing / 2, pcb_bolt_y_spacing / 2 + pcb_offset, base_thickness ])
				cylinder(d = pcb_standoff_diameter, h = pcb_standoff_height);
			translate([ -pcb_bolt_x_spacing / 2, -pcb_bolt_y_spacing / 2 + pcb_offset, base_thickness ])
				cylinder(d = pcb_standoff_diameter, h = pcb_standoff_height);
			translate([ pcb_lone_bolt_x_offset / 2, -pcb_lone_bolt_y_offset / 2 + pcb_offset, base_thickness ])
				cylinder(d = pcb_standoff_diameter, h = pcb_standoff_height);
		}

		// Bolt holes
		translate([ -pcb_bolt_x_spacing / 2, pcb_bolt_y_spacing / 2 + pcb_offset, -1 ])
			cylinder(d = pcb_bolt_hole_size, h = 10);
		translate([ -pcb_bolt_x_spacing / 2, -pcb_bolt_y_spacing / 2 + pcb_offset, -1 ])
			cylinder(d = pcb_bolt_hole_size, h = 10);
		translate([ pcb_lone_bolt_x_offset / 2, -pcb_lone_bolt_y_offset / 2 + pcb_offset, -1 ])
			cylinder(d = pcb_bolt_hole_size, h = 10);

		// Countersinks
		translate([ -pcb_bolt_x_spacing / 2, pcb_bolt_y_spacing / 2 + pcb_offset, -0.3 ])
			cylinder(r2 = 1.5, r1 = 3.5, h = 2.3);
		translate([ -pcb_bolt_x_spacing / 2, -pcb_bolt_y_spacing / 2 + pcb_offset, -0.3 ])
			cylinder(r2 = 1.5, r1 = 3.5, h = 2.3);
		translate([ pcb_lone_bolt_x_offset / 2, -pcb_lone_bolt_y_offset / 2 + pcb_offset, -0.3 ])
			cylinder(r2 = 1.5, r1 = 3.5, h = 2.3);

		// Cutout for USB Connector
		usb_opening_height = 4.1;
		translate(
			[ 0, pcb_length / 2, base_thickness + pcb_standoff_height + pcb_thickness + usb_opening_height / 2 - 0.2 ])
			cube([ 9.5, 10, usb_opening_height ], center = true);

		// Cutout for power LED
		led_width = 5.2;
		led_height = 2.2;
		translate([
			pcb_width / 2 - 4.910, pcb_length / 2,
			base_thickness + pcb_standoff_height + pcb_thickness + led_height / 2 - 0.1
		]) cube([ led_width, 10, led_height ], center = true);
	}
}

// **** Lid ****
module lid() {
	translate([ 0, 0, 20 ])

		difference() {

		union() {
			difference() {
				translate([ 0, 0, height / 2 ]) minkowski() {
					cube(
						[
							width - corner_radius - corner_radius, depth - corner_radius - corner_radius,
							height - corner_radius -
							corner_radius
						],
						center = true);
					sphere(r = corner_radius);
				}

				// Slice off bottom
				translate([ 0, 0, height / 2 - base_thickness ]) cube([ width + 1, depth, height ], center = true);
			}

			// TODO: support in middle
			translate([ 1.51 + wall_thickness - width / 2, 20, 18 ]) cube([ 3, 25, 3 ], center = true);
			translate([ width / 2 - 1.51 - wall_thickness, 20, 18 ]) cube([ 3, 25, 3 ], center = true);

			translate([ 1.51 + wall_thickness - width / 2, -20, 18 ]) cube([ 3, 25, 3 ], center = true);
			translate([ width / 2 - 1.51 - wall_thickness, -20, 18 ]) cube([ 3, 25, 3 ], center = true);

			translate([ 0, -1.51 - wall_thickness + depth / 2, 18 ]) cube([ 30, 3, 3 ], center = true);
		}

		// Bolt holes
		translate([ -pcb_bolt_x_spacing / 2, pcb_bolt_y_spacing / 2 + pcb_offset, 15 ])
			cylinder(d = pcb_bolt_hole_size, h = 10);
		translate([ -pcb_bolt_x_spacing / 2, -pcb_bolt_y_spacing / 2 + pcb_offset, 15 ])
			cylinder(d = pcb_bolt_hole_size, h = 10);
		translate([ pcb_lone_bolt_x_offset / 2, -pcb_lone_bolt_y_offset / 2 + pcb_offset, 15 ])
			cylinder(d = pcb_bolt_hole_size, h = 10);

		// Countersinks
		translate([ -pcb_bolt_x_spacing / 2, pcb_bolt_y_spacing / 2 + pcb_offset, 20 - 3.7 ])
			cylinder(r1 = 1.5, r2 = 3.5, h = 2.3);
		translate([ -pcb_bolt_x_spacing / 2, -pcb_bolt_y_spacing / 2 + pcb_offset, 20 - 3.7 ])
			cylinder(r1 = 1.5, r2 = 3.5, h = 2.3);
		translate([ pcb_lone_bolt_x_offset / 2, -pcb_lone_bolt_y_offset / 2 + pcb_offset, 20 - 3.7 ])
			cylinder(r1 = 1.5, r2 = 3.5, h = 2.3);

		// TODO: LED ring and sync button
	}
}

box();
// lid();
