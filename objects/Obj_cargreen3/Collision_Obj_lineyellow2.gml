
if (!audio_is_playing(natal8)) {
    audio_play_sound(natal8, 2, false);
}

if (other.object_index == Obj_lineyellow2) {
    global.score += 1;
}