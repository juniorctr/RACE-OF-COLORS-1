obj_SoundManager.tocarSfx(snd_coleta_pontos);
instance_destroy(other);

if (other.object_index == Obj_ballyellow) {
    global.score += 10;
    instance_destroy(other);
}

