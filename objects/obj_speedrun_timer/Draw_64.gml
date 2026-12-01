if (variable_global_exists("speedrunStarted") && global.speedrunStarted) {
    var total_seconds = global.speedrunTimer;
    var minutes = floor(total_seconds / 60);
    var seconds = floor(total_seconds mod 60);
    var milliseconds = floor((total_seconds - floor(total_seconds)) * 100);

    var min_str = (minutes < 10) ? "0" + string(minutes) : string(minutes);
    var sec_str = (seconds < 10) ? "0" + string(seconds) : string(seconds);
    var ms_str  = (milliseconds < 10) ? "0" + string(milliseconds) : string(milliseconds);
    var display_time = min_str + ":" + sec_str + "." + ms_str;

    draw_text(20, 20, display_time);
}