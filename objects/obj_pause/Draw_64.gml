draw_set_font(ImposingFont)


progress_k = lerp(progress_k, progress, 0.10);
if (progress_k >= 2-0.02) { progress = 0; progress_k = 0; }

if (keyboard_check_pressed(vk_escape) || keyboard_check_pressed(vk_enter) || gamepad_button_check_released(0, gp_start)) {
	if (progress == 1) { progress = 2; }
	else { progress_k = 0; progress = 1; }
}

image_angle = 90*(1-progress_k);
image_alpha = 1-abs(1-progress_k);
//x = lerp(0, xstart, clamp(progress_k, 0, 1));
//y = lerp(ystart, room_height, clamp(progress_k, 1, 2)-1);

var _click = mouse_check_button_pressed(mb_left) || gamepad_button_check_pressed(0, gp_face1) || gamepad_button_value(0, gp_shoulderr) > 0.5 || gamepad_button_value(0, gp_shoulderrb) > 0.5;
var _mx = device_mouse_x_to_gui(0);
var _my = device_mouse_y_to_gui(0);

if (gamepad_is_connected(0) && global.gamepad) {
	_mx = (global.cam_size[0])*(0.5+0.5*gamepad_axis_value(0, gp_axisrh))
	_my = (global.cam_size[1])*(0.5+0.5*gamepad_axis_value(0, gp_axisrv))
	if (progress) { draw_circle(_mx, _my, 5, true); }
}


var _hover = _mx > bbox_left+8 && _mx < (bbox_right-8) && _my > bbox_top && _my < bbox_bottom;
hover_k = lerp(hover_k, _hover, 0.5);
if (global.pause_menu == self) { image_index = image_index_value; }



if (instance_exists(global.pause_menu) && global.pause_menu.id != id) { 
	var pmenu = global.pause_menu;
	var dist = point_distance(pmenu.xstart, pmenu.ystart, xstart, ystart);
	var ang = point_direction(pmenu.xstart, pmenu.ystart, xstart, ystart);
	x = pmenu.xstart+dist*dcos(ang+image_angle)
	y = pmenu.ystart-dist*dsin(ang+image_angle)
	depth = global.pause_menu.depth - 10;
	if (innerSpr != spr_menubacking_minimap_screen && innerSpr != spr_menubacking_minimap_screen_2) {
		image_xscale = image_xscale_start + 0.05*hover_k;
		image_yscale = image_yscale_start + 0.05*hover_k;
	}
}


var _x = lerp(bbox_left, bbox_right, 0.5);
var _y = lerp(bbox_top, bbox_bottom, 0.5);
if (global.pause_menu == self) { image_index = image_index_value; }
if (innerSpr == -1) { draw_self(); }
else if (innerSpr == -2) { }
else { draw_sprite_ext(innerSpr, 0, _x, _y, 1, 1, image_angle, c_white, image_alpha); }
image_index = 2*_hover;


if (innerSpr != -2) {
	draw_set_alpha(image_alpha);
	draw_set_halign(fa_center);
	draw_set_valign(fa_middle);
	//draw_text(lerp(bbox_left, bbox_right, 0.5), lerp(bbox_top, bbox_bottom, 0.5), innerText);
	draw_text_transformed(_x, _y, innerText, 1, 1, image_angle);
}
draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_alpha(1);


pause_menu_func(_hover, _click);

//draw_text(15, 10, "Controls:")
//draw_text(15, 60, "A / left arrow / dpad left (gp) - Move Left")
//draw_text(15, 120, "D / right arrow / dpad right (gp) - Move Right")
//draw_text(15, 180, "W / up arrow / space / dpad up (gp)/ A (gp) - Jump")
//draw_text(15, 240, "S / down arrow / dpad down (gp) - Dive")
//draw_text(15, 300, "R / start (gp) - Restart")
//draw_text(15, 360, "Tab / select (gp) - Show Map")
//draw_text(15, 420, "E / X (gp) - Interact")
//draw_text(15, 480, "M / Y (gp) - Toggle Minimap")


draw_set_font(MainFont)