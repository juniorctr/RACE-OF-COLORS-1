obj_SoundManager.tocarSfx(perda_pontos);

if (!is_blinking) { // Só perde vida se não estiver piscando
    global.lives -= 1;

    // Inicia o efeito de piscar
    is_blinking = true;
    blink_timer = 60; // Tempo em frames (60 = 1 segundo)

    // Destroi a bola
    instance_destroy(other);
}

if (other.object_index == Obj_ballred) {
    global.score += 10;
    instance_destroy(other);
}
if (other.object_index == Obj_ballblue
 || other.object_index == Obj_ballgreen
 || other.object_index == Obj_ballyellow) {
    global.score -= 5;
    instance_destroy(other);
}

// Se vidas acabarem → Game Over
if (global.lives <= 0) {
   obj_SoundManager.tocarSfx(snd_gameover);
   audio_stop_all();
   room_goto(room_perdeu);
}

