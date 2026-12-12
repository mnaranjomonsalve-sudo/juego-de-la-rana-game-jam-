#region permite abrir y serrar el menu cuando la rana este en el suelo

if(global.lansamiento_confirmado == false){
	
	if(keyboard_check_pressed(vk_enter)){
		
		_menu = !_menu
		
	}
	
}

#endregion
#region activa o desactiva las instacnias cuando se cierra o abre el menu

if(_menu == false){
	
	instance_activate_all();
	
}
else{
	
	instance_deactivate_object(obj_rana);
	instance_deactivate_object(obj_controlador_moscas);
	instance_deactivate_object(obj_barra_lansamiento);
	
}

#endregion
#region permite moverse entre las opciones y tambien comprarlas

if(_menu == true){
	
	var _movx = keyboard_check_pressed(vk_right) - keyboard_check_pressed(vk_left)
	var _movy = keyboard_check_pressed(vk_down) - keyboard_check_pressed(vk_up);
	
	if (_movx != 0) {
		
		_columna_actual += _movx;
		_columna_actual = clamp(_columna_actual, 0, 3)
		
	}
	if (_movy != 0) {
		
		_fila_actual += _movy;
		_fila_actual = clamp(_fila_actual, 1, 2);
		
	}
	
	#region efecto de las mejoras
	
	var _mejora_selecionada = _mejoras[_fila_actual - 1][_columna_actual];
	var _precio = _mejora_selecionada[PRECIO]
	var _nivel = _mejora_selecionada[NIVEL]
	var _nivel_max = _mejora_selecionada[NIVL_MAX]
	var _indice = _mejora_selecionada[INDICE]
	
	if(keyboard_check_pressed(vk_space) or keyboard_check_pressed(ord("Z"))){
		
		if(_nivel >= _nivel_max){
			
			audio_play_sound(sfx_menu_error, 15, false);
			exit;
			
		}
		if(_indice == RECUPERAR_BONUS){
			
			var _todos = true;
				
			with(obj_registros){
				
				if(_bonus == false){
					
					_todos = false;
				
				}
				
			}
			
			if(_todos = true){
					
				audio_play_sound(sfx_menu_error, 15, false);
				exit
					
			}
			
			if(global._moscas >= _precio){
				
				audio_play_sound(sfx_menu_comprar, 15, false);
				
				global._moscas -= _precio;
				
				with(obj_registros){_bonus = true;} // Recuperar bonus
			
			}
			else{audio_play_sound(sfx_menu_error, 15, false);}
		
		}
		else if(global._moscas >= _precio){
			
			audio_play_sound(sfx_menu_comprar, 15, false);
			
			global._moscas -= _precio;
			_mejoras[_fila_actual -1][_columna_actual][PRECIO] = floor(_precio * 1.10);
			_mejoras[_fila_actual -1][_columna_actual][NIVEL] ++;
			
			#region Aplicar mejora
			
			switch(_indice){
				
				case FUERZA:
				
				global._fuerza += 40; // Aumentar fuerza
				
				break;
				
				case ELASTICIDAD:
				
				global._elasticidad += 0.1; // Aumentar elasticidad
				
				break;
				
				case AERODINAMICA:
				
				global._aerodinamica += 0.3; // Aumentar aerodinamica
				
				break;
				
				case SALTOS_EXTRA:
				
				global._saltos_estra += 1; // Añadir salto extra
				
				break;
				
				case RECOLECTOR:
				
				global.moscas_extra += 0.1; // Aumentar moscas
				
				break;
				
				case REFLEJOS:
				
				global._indicador_spd *= 0.90; // Reducir velocidad
				
				break;
				
				case MAS_BONUS:
				
				global.efecto_bonus += 0.05; // Aumentar bonus
				
				break;
				
			}

#endregion
			
		}
		else{audio_play_sound(sfx_menu_error, 15, false);}
		
	}

    #endregion
	
}
else{_fila_actual = 1; _columna_actual = 0;}

#endregion