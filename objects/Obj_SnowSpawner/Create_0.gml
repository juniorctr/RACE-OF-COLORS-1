// quantidade total de neve na tela
quantidade_neve = 150; // ajuste se quiser mais ou menos

for (var i = 0; i < quantidade_neve; i++)
{
    // cria neve em posições aleatórias
    instance_create_layer(irandom(room_width), irandom(room_height), "Instances", Obj_Neve);
}
