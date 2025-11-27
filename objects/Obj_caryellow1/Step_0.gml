// --- Piscagem quando sofre dano ---
if (is_blinking) {
    blink_timer -= 1;

    if (blink_timer mod 5 == 0) visible = !visible;

    if (blink_timer <= 0) {
        is_blinking = false;
        visible = true;
    }
}

// --- Movimento ---
var vel = 5;

if (global.move_left)  x -= vel;
if (global.move_right) x += vel;

