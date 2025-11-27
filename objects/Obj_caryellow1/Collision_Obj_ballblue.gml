obj_SoundManager.tocarSfx(perda_pontos);

// --- 1) SE A BOLA FOR DIFERENTE DA COR DO CARRO → PERDE VIDA ---
if (!is_blinking) { // Só perde vida se não estiver piscando
    global.lives -= 1;

    // Inicia efeito de piscar
    is_blinking = true;
    blink_timer = 60;

    // Destrói a bola que bateu
    instance_destroy(other);
}

// --- 2) SE A BOLA FOR CORRETAMENTE A QUE TIRA PONTOS → REMOVE 5 ---
if (other.object_index == Obj_ballblue
 || other.object_index == Obj_ballred
 || other.object_index == Obj_ballgreen) 
{
    global.score -= 5;
    instance_destroy(other);
}

// --- 3) GAME OVER ---
if (global.lives <= 0) {
   obj_SoundManager.tocarSfx(snd_gameover);
   audio_stop_all();
   room_goto(room_perdeu);
}
