if (!is_blinking) { // Só perde vida se não estiver piscando
    global.lives -= 1;

    // Inicia o efeito de piscar
    is_blinking = true;
    blink_timer = 60; // Tempo em frames (60 = 1 segundo)

    // Destroi a bola
    instance_destroy(other);
}


// Se vidas acabarem → Game Over
if (global.lives <= 0) {
         obj_SoundManager.tocarSfx(snd_gameover);
		audio_stop_all();
    room_goto(room_perdeu_Child_F2);
}