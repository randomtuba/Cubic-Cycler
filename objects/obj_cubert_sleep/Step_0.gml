timer++;
if (image_index == 0) {
	image_xscale = 1 + 0.2*dsin(2*timer);
	image_yscale = 1 - 0.1*dsin(2*timer);
	var g = instance_create_depth(bbox_left, y, depth+20, obj_cubert_sleep);//merely for the ray effect in "Draw" event
	g.image_index = 6;
	if (g.depth < depth) { g.depth = depth + 1; }
} else if (image_index == 1) {
	y = ystart - 32*dsin(2*timer);
	x = xstart + 5*dcos(1.3*timer);
	
	var p = instance_create_depth(bbox_left, y, depth+20, obj_cubert_sleep);
	p.image_index = 2;
	p.x = x;
	p.y = y;
	if (p.depth < depth) { p.depth = depth + 1; }
	
	var r = irandom_range(0, 0.5*sec);
	if (!r) {
		var s = instance_create_depth(bbox_left, y, depth+20, obj_cubert_sleep);
		s.image_index = 2+irandom_range(1, 3);
		s.x = irandom_range(8, global.cam_size[0]-8);
		s.y = irandom_range(8, global.cam_size[1]-8);
		if (s.depth < depth) { s.depth = depth + 1; }
	}
} else if (image_index = 2) {
	x-=3;
	if (x < -200) { instance_destroy(); }
} else {
	x-=3;
	image_angle += rspd;
	image_xscale = dsin(timer*c);
	image_yscale = dsin(timer*c);
	image_alpha = dsin(timer*c)
	if (x < -200 || timer*c > 180) { instance_destroy(); }
}
var _delete_key = (keyboard_check(vk_escape) || keyboard_check(vk_enter)) && (keyboard_check(vk_shift) || keyboard_check(vk_space)) && (keyboard_check(ord("R")) || keyboard_check(ord("Q")));
if (delete_progress > 0 && !_delete_key) { delete_progress*=0.95 }
if (_delete_key) { delete_progress++; }
if (delete_progress > 3*sec) {
	delete_progress = 0;
	with (obj_cubert_sleep) { instance_destroy(); }
	checkpoint_delete();
	game_end();
}
