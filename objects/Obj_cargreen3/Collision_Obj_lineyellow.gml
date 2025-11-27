
if (!audio_is_playing(natal7)) {
    audio_play_sound(natal7, 2, false);
}

if (other.object_index == Obj_lineyellow) {
    global.score += 1;
}