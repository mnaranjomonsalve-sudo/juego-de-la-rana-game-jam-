if(!instance_exists(obj_rana)){exit;}

#region Actualizar el alfa

if(_bonus == false){

    image_alpha = 0.25;

}
else{

    image_alpha = 1;

}

#endregion
#region verificar si la rana sobrepasa la altura

if(global.lansamiento_confirmado == true and obj_rana._velocidad_y <= 0){
	
	var _altura_rana = obj_rana.y + (sprite_get_height(obj_rana.sprite_index) / 2);
	
	if(_altura_rana < y and _dar == true){
		
		_moscas = false
		
		var _tono = random_range(0.90, 1.50);
		var _volumen = random_range(0.85, 1.50);
			
		audio_play_sound(sfx_moscas_8bit_recortada, 15, false, _volumen, 0, _tono);
		
		if(_bonus == true){
			
			global._moscas += _valor + floor(_valor * global.efecto_bonus) + global.moscas_extra;
			_bonus = false;
			_dar = false;
			
			show_debug_message("moscas: " + string(global._moscas))
			show_debug_message("obj de control alcansado: " + string(y))
			
		}
		else{
			
			global._moscas += _valor + global.moscas_extra;
			_dar = false;
			
			show_debug_message("moscas: " + string(global._moscas))
			
		}
		
	}
	if(global.lansamiento_confirmado = false){_moscas = true;}
	
}
else if(global.lansamiento_confirmado == false){
	
	_dar = true;
	
}


#endregion

if(PRUEBA){
	
	if(keyboard_check_pressed(ord("G"))){
		
		_bonus = true;
		
	}
	
}