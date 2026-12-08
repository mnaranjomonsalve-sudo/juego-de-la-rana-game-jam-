#region Detectar cuando se pulsa espacio 
var _presionado = keyboard_check_pressed(vk_space);
#endregion
#region Obtener potencia y precision/ comportamiento de la barra

if(_presionado == true and global.lansamiento_confirmado == false){
	
	_potencia = ((_indicador_x - _barra_x) / (_barra_ancho - _indicador_ancho)) * 11;
	_potencia = clamp(_potencia, 0, 11);
	
	if(_potencia < 3){
		
		_calidad = "Weak"
		_presicion = 1.75;
		
	}
	else if(_potencia < 7){
		
		_calidad = "Normal"
		_presicion = 1.85
		
	}	
	else if(_potencia < 9){
		
		_calidad = "Good"
		_presicion = 1.91
		
	}
	else if(_potencia < 10.5){
		
		_calidad = "Excellent"
		_presicion = 1.95
		
	}
	else{
		
		_calidad = "CRACKED 11"
		_presicion = 1.995
		
	}

	#region Actualisar resultados
	
	global.lansamiento_confirmado = true;
	
	global.lansamiento_presicion = _presicion;
	global.lansamiento_potencia = _potencia;
	global.lansamiento_calidad = _calidad;
	
	show_debug_message("Potencia: " + string(global.lansamiento_potencia));
	show_debug_message("Calidad: " + _calidad)
	show_debug_message("Presicion: " + string(global.lansamiento_presicion));	
	
	#endregion
}
else{
	
	var _limite_der = _barra_x + _barra_ancho - _indicador_ancho;
	var _limite_izq = _barra_x; 
	
	_indicador_x += _indicador_spd * (delta_time / 1000000) * _indicador_direccion;
	
	if (_indicador_x >= _limite_der){
		
		_indicador_x = _limite_der;
		_indicador_direccion = -1;
		
	}
	else if (_indicador_x <= _limite_izq){
		
		_indicador_x = _limite_izq;
		_indicador_direccion = 1;
		
	}
	
} 

#endregion
#region Reiniciar para pruebas
if(PRUEBA){
	
	var _resetear = keyboard_check_pressed(ord("R"))
	if(_resetear){
		
		_indicador_x = _barra_x;
		_indicador_direccion = 1;
		
		_potencia = 0;
		_calidad = "";
		_presicion = 1;
		
		global.lansamiento_confirmado = false;
		
	}
	
}
#endregion