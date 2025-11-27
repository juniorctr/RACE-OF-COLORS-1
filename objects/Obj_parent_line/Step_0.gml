// Parent: movimento de queda universal
var fall_speed = 6; // ajuste se quiser mais rápido/lento

// se a instância filha já definiu 'velocidade', respeite-a
if (variable_instance_exists(id, "velocidade")) {
    y += velocidade;
}
else if (variable_instance_exists(id, "vspeed")) {
    y += vspeed;
}
else {
    y += fall_speed;
}

// destruir quando sair da tela
if (y > room_height + 32) {
    instance_destroy();
}
