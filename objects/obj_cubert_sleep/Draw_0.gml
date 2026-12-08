var p = delete_progress / (3*sec);
var _x = p*p*random_range(-3, 3);
var _y = p*p*random_range(-3, 3);
var r1 = 150;
var r2 = 240;
draw_set_alpha(p);
draw_set_color(make_colour_rgb(255, 255-200*p, 255-200*p));
draw_line(
	room_width/2+r1*dcos(360*p)+_x, room_height/2+r1*dsin(360*p)+_y,
	room_width/2+r2*dcos(360*p)+_x, room_height/2+r2*dsin(360*p)+_y
);
draw_set_color(c_white);
draw_set_alpha(1);

draw_self();