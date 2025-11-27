// Tutorial simples que some após o primeiro clique
if (global.tutorial_ativo) {

    if (mouse_check_button_pressed(mb_left)) {
        global.tutorial_ativo = false; // remove texto
    }

    // não pausa o jogo — só faz o texto sumir depois do clique
}

// --- Segurança: garante variáveis globais (evita erros) ---
if (!variable_global_exists("lives"))       global.lives       = 5;
if (!variable_global_exists("score"))       global.score       = 0;
if (!variable_global_exists("move_left"))   global.move_left   = false;
if (!variable_global_exists("move_right"))  global.move_right  = false;
if (!variable_global_exists("tempo"))       global.tempo       = 0;


// --- Reset de movimento (a cada step desliga, só liga se apertado) ---
global.move_left  = false;
global.move_right = false;


// --- CONTROLE DE TOQUE/CLICK PARA MOBILE E PC ---
var mx = device_mouse_x(0);
var my = device_mouse_y(0);

var gui_w = display_get_gui_width();
var gui_h = display_get_gui_height();

if (device_mouse_check_button(0, mb_left)) {
    if (my > gui_h * 0.6) { // somente na região inferior da tela
        if (mx < gui_w * 0.5) {
            global.move_left = true;
        } else {
            global.move_right = true;
        }
    }
}


// --- Controle de piscagem ---
if (instance_exists(Obj_caryellow1)) {
    with (Obj_caryellow1) {
        if (is_blinking) {
            blink_timer -= 1;
            if (blink_timer mod 5 == 0) visible = !visible;
            if (blink_timer <= 0) {
                is_blinking = false;
                visible = true;
            }
        }
    }
}


// --- CONDIÇÃO DE DERROTA ---
if (global.lives <= 0) {
    audio_stop_all();
    room_goto(room_perdeu);
}


// --- CONDIÇÃO DE FASE / VITÓRIA ---
if (segundos >= 150) {
    audio_stop_all();
    room_goto(room_vitoria);
}
