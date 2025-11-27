
if (!audio_is_playing(natal6)) {
    audio_play_sound(natal6, 2, false);
}

if (other.object_index == Obj_linered2) {
    global.score += 1;
}