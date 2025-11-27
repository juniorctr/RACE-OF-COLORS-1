
if (!audio_is_playing(natal2)) {
    audio_play_sound(natal2, 2, false);
}

if (other.object_index == Obj_lineblue2) {
    global.score += 1;
}
