
acao = function() {
	musica_flag = !musica_flag;
	obj_SoundManager.setTocarMusica(musica_flag);
	
	
	if (musica_flag)
	{
	sprite_index =spr_sound_on;

	if (!audio_is_playing(snd_menu)) {
    obj_SoundManager.tocarMusica(snd_menu);
}
		
	}
	else
	{
	audio_stop_all()
	sprite_index = spr_sound_off;
	}
}

