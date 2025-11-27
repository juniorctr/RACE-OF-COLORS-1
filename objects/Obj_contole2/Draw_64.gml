
// ======= TEMPO =======
draw_sprite_ext(icone_tempo, 0, 30, 23, 0.5, 0.5, 0, c_white, 1);
draw_text(88, 22, "Tempo: " + string(global.tempo));


// ======= SCORE =======
draw_text(390, 22, "Score: " + string(global.score));

// ======= VIDAS =======
var x_start = 200;
var y_start = 22;

for (var i = 0; i < global.lives; i++) {
    draw_sprite_ext(icone_vida, 0, x_start + (i * 25), y_start, 0.3, 0.3, 0, c_white, 1);
}


if (global.tutorial_ativo) {

    // --- Fundo semi-transparente ---
    draw_set_alpha(0.65);
    draw_set_color(c_dkgrey);

    draw_rectangle(
        0,                                   // x1
        display_get_gui_height() * 0.50,     // y1
        display_get_gui_width(),           // x2
        display_get_gui_height() * 0.80,     // y2
        false                                // sem borda
    );

    draw_set_alpha(1); // restaura a opacidade


    // --- Texto do tutorial ---
    draw_set_font(fnt_tutorial);
    draw_set_color(c_white);
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);

    var cx = display_get_gui_width() * 0.5;
    var cy = display_get_gui_height() * 0.65;

    draw_text(cx, cy,
        "PEGUE  AS FAIXAS AZUL VERMELHO VERDE AMARELO,.\n\n"+
        " SE PASSAR 30S SEM TOCAR MUSICA PERDE O JOGO.\n\n" +
        "AS FAIXAS COM CORES SECUDARIA PERDEM VIDAS.\n\n" +
        "TOQUE PARA JOGAR!"
    );

    return;
}