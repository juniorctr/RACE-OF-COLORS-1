segundos += 1;
/// ALARM[1] — FAIXAS EXTRAS

var posicoes = [125, 194, 270, 340];
var x2;

// Escolhe coluna aleatória
x2 = posicoes[irandom(array_length(posicoes)-1)];

// Distância mínima entre faixas
var distancia_minima = 300;

// Verifica se tem faixa na mesma coluna dentro da distância mínima
var pode_criar = true;

with (Obj_parent_line)
{
    // mesma coluna?
    if (x == x2)
    {
        // está muito perto?
        if (y < distancia_minima)
        {
            pode_criar = false;
        }
    }
}

// Se não puder criar, reagenda o alarm e sai
if (!pode_criar)
{
    alarm[1] = irandom_range(40, 120); // tenta de novo em breve
    exit;
}

// Escolhe tipo de faixa extra
var tipo_extra = choose(
    Obj_line1, Obj_line2, Obj_line3, Obj_line4,
    Obj_line5, Obj_line6, Obj_line7, Obj_line8
);

// Criar faixa
var e = instance_create_layer(x2, -32, "Instances", tipo_extra);
e.velocidade = 7;

// Reinicia o alarm
alarm[1] = irandom_range(30, 120);
