/// CREATE — CONTROLE GERAL

global.tutorial_ativo = true;

// Variáveis globais de segurança
if (!variable_global_exists("lives"))      global.lives = 5;
if (!variable_global_exists("score"))      global.score = 0;
if (!variable_global_exists("tempo"))      global.tempo = 60;
if (!variable_global_exists("move_left"))  global.move_left = false;
if (!variable_global_exists("move_right")) global.move_right = false;


global.score = 0;
global.tempo = 60;
segundos = 0;


global.tempo = 0;             // contador de segundos
global.tempo_acumulado = 0;   // acumula o tempo real

// ---- Posições possíveis das faixas ----
posicoes = [125, 194, 270, 340];

// ---- FAIXAS PRINCIPAIS ----
faixas_principais = [
    Obj_lineblue,
    Obj_lineblue2,
    Obj_linegreen,
    Obj_linegreen2,
    Obj_linered,
    Obj_linered2,
    Obj_lineyellow,
    Obj_lineyellow2
];

// Intervalos (em steps)
intervalos = [
    60,    // 10s
    600,   // 11s
    1220,  // 21s
    610,   // 11s
    610,   // 11s
    1220,  // 21s
    1220,  // 21s
    610    // 11s
];

indice_faixa = 0;

// Inicia o primeiro alarme
alarm[0] = intervalos[indice_faixa];

// Controle de música
tempo_sem_musica = 0;

musicas = [
    natal1,
    natal2,
    natal3,
    natal4,
    natal5,
    natal6,
    natal7,
    natal8
];

// ---- ATIVA O ALARM DAS FAIXAS EXTRAS ----
alarm[1] = irandom_range(30, 180);

