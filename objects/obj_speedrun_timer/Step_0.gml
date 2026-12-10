// start speedrun timer in tutorial, press f6

if (keyboard_check_pressed(vk_f6) && room == rm_mainmenu){
	
	global.speedrunStarted = true;
	show_debug_message("speedrunTimer started, enter Act 1 to begin run");
	
	
}
//starts upon entering act tutorial
if(global.speedrunStarted == true && (global.act == 0||global.act == 1||global.act == 2) && !(room== rm_mainmenu || room== rm_controls || room == rm_winscreen)) {
	global.speedrunTimer += delta_time / 1000000;
}