
global.tutorial_ativo = true;

// inicializa uma única vez
if (!variable_global_exists("lives")) {
    global.lives = 5;
}
global.score = 0;
global.tempo = 60;
segundos = 0;


// Movimentos iniciam desligados
global.move_left  = false;
global.move_right = false;

// Constantes da pista
faixas = [140, 210, 285, 355];
faixa_min_x = 105;
faixa_max_x = 390;

// Alarm e partículas
alarm[0] = 30;
ps_temp = noone;
p_temp = noone;
