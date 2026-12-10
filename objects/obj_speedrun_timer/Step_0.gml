// start speedrun timer in tutorial, press f6

if (keyboard_check_pressed(vk_f6) && room == rm_mainmenu){
	
	global.speedrunStarted = true;
	
	
}
//starts upon entering act tutorial
if((global.act == 0||global.act == 1||global.act == 2) && !(room== rm_mainmenu || room== rm_controls || room == rm_winscreen || room == rm_credits)) {
	global.speedrunTimer += 1 / sec;
}