segundos += 1;
/// ALARM[0] — FAIXAS PRINCIPAIS

// Se acabaram as faixas principais → parar
if (indice_faixa >= array_length(faixas_principais)) exit;

// Pega o tipo da faixa
var tipo = faixas_principais[indice_faixa];

// Posição aleatória
var x_pos = posicoes[irandom(array_length(posicoes) - 1)];

// Cria a faixa
var f = instance_create_layer(x_pos, -32, "Instances", tipo);
f.velocidade = 7;

// Próxima faixa
indice_faixa++;

if (indice_faixa < array_length(intervalos))
    alarm[0] = intervalos[indice_faixa];
