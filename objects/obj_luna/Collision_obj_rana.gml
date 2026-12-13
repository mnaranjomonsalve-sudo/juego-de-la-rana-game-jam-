#region cambia a la musica de victoria

	audio_stop_all();
	
	instance_deactivate_all(true);
	
	_collision_rana = true;
	
	other._estado_rana = FASE_IDLE;

#endregion