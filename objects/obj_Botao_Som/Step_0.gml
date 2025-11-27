image_xscale = lerp(image_xscale, escala_x, .1);
image_yscale = lerp(image_yscale, escala_y, .1);



if(musica_flag)
{
    sprite_index = spr_sound_on;
}

else
{
    sprite_index = spr_sound_off;
}