if (variable_global_exists("speedrunStarted") && global.speedrunStarted) {
    var total_seconds = global.speedrunTimer;
	
    var minutes = floor(total_seconds / 60);
    var seconds = floor(total_seconds mod 60);
    var milliseconds = floor((total_seconds - floor(total_seconds)) * 100);
    var minute = (minutes < 10) ? "0" + string(minutes) : string(minutes);
    var secs = (seconds < 10) ? "0" + string(seconds) : string(seconds);
    var ms  = (milliseconds < 10) ? "0" + string(milliseconds) : string(milliseconds);
    var display_time = minute + ":" + secs + "." + ms;

	draw_set_halign(fa_left);
	draw_set_valign(fa_top);
    draw_text(20, 20, display_time);
}