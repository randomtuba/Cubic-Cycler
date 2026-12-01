// start speedrun timer in tutorial, press f6

if (keyboard_check_pressed(vk_f6) && get_level_map() == global.tutorial_map){
	
	global.speedrunStarted = true;
	show_debug_message("speedrunTimer started,enter Act 1 to begin run");
	
	
}
//starts upon entering act 1
if(global.speedrunStarted == true && (global.act == 1||global.act == 2)){
	global.speedrunTimer += delta_time / 1000000;
}