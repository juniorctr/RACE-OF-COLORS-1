
if (!audio_is_playing(natal5)) {
    audio_play_sound(natal5, 2, false);
}

if (other.object_index == Obj_linered) {
    global.score += 1;
}