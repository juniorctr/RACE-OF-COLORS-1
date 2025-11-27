var mx = device_mouse_x(0);
var my = device_mouse_y(0);

global.move_right =
    device_mouse_check_button(0, mb_left) &&
    point_in_rectangle(mx, my, x, y, x + sprite_width, y + sprite_height);
