x += hsp;
y += vsp;

// se saiu da tela, volta para cima
if (y > room_height) {
    y = -16;
    x = irandom_range(0, room_width);
}
