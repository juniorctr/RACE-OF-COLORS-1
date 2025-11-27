

// Tutorial simples que some após o primeiro clique
if (global.tutorial_ativo) {

    if (mouse_check_button_pressed(mb_left)) {
        global.tutorial_ativo = false; // remove texto
    }

    
}
// Segurança
if (!variable_global_exists("lives")) global.lives = 5;
if (!variable_global_exists("score")) global.score = 0;
if (!variable_global_exists("move_left")) global.move_left = false;
if (!variable_global_exists("move_right")) global.move_right = false;
if (!variable_global_exists("tempo")) global.tempo = 0;



// Reset do movimento
global.move_left = false;
global.move_right = false;

// --- CONTROLE MOBILE/PC ---
var mx = device_mouse_x(0);
var my = device_mouse_y(0);

var gui_w = display_get_gui_width();
var gui_h = display_get_gui_height();

if (device_mouse_check_button(0, mb_left))
{
    if (my > gui_h * 0.6)
    {
        if (mx < gui_w * 0.5)
             global.move_left = true;
        else global.move_right = true;
    }
}

// --- CONTROLE DA MÚSICA ---
var tocando = false;

for (var i = 0; i < array_length(musicas); i++)
{
    if (audio_is_playing(musicas[i])) {
        tocando = true;
        break;
    }
}

global.tempo_acumulado += delta_time / 1000000;

// Quando bater 1 segundo → aumenta +1
if (global.tempo_acumulado >= 1)
{
    global.tempo += 1;        // conta 0,1,2,3,4...
    global.tempo_acumulado = 0;
}


if (tocando)
    tempo_sem_musica = 0;
else
    tempo_sem_musica += 1;

// Se passar 3 segundos sem música → perdeu
if (tempo_sem_musica >= 1800)
{   audio_stop_all();
    room_goto(room_perdeu_Child_F2);
}



// --- CONDIÇÃO DE FASE / VITÓRIA ---
if (segundos >= 100) {
    audio_stop_all();
    obj_SoundManager.tocarSfx(natal8); // toca apenas uma vez
    room_goto(room_vitoria_Child_FS2);
}

