#region Gestion del vuelo
	
switch (_estado){
    
	case 0: // ESPERANDO SALTO
	
	if(global.lansamiento_confirmado){
		
		_potencia = global.lansamiento_potencia; // Obtener resultados del minijuego
		_presicion = global.lansamiento_presicion; // Obtener resultados del minijuego

		_altura_salto = _altura_base * (_potencia / 11) * _presicion; // Calcular altura del salto
		_altura_salto = max(_altura_salto, 10);
		
		_inicio_y = _rana.y; // Guardar posicion inicial
		
		_rana._animacion = "preparacion"; // establecer animacion de la rana en preparacion
		
		_tiempo_estado = 0; 
		_estado = 1;
		
		global.lansamiento_confirmado = false; // establcer confirmacion del lansamiento en false para evitar que se repita el codigo 
		
		global.salto_curso = true;
		global.vuelo_completado = false;

    }
	
	break;
	case 1: // PREPARACION DEL SALTO
	
    if(_rana.image_speed == 0){
		
		_rana._animacion = "salto";
		_duracion_vuelo = max(1, _altura_salto / _altura_base); // Duracion proporcional a la altura
		_tiempo_estado = 0;
		_estado = 2;

    }
	
	break;
    case 2: // SALTO Y CAIDA
	
	_tiempo_estado += delta_time / 1000000;
	
	var _progreso = clamp(_tiempo_estado / _duracion_vuelo, 0, 1);
	
	// Curva del salto
	var _curva = 4 * _progreso * (1 - _progreso);
	
	// Actualizar posicion vertical
	_rana.y = _inicio_y - (_altura_salto * _curva);
	
	// Cambiar a animacion de caida
	if(_progreso >= 0.5 and _rana._animacion != "caida"){
		
		_rana._animacion = "caida";
		
	}
	
	// Finalizar trayectoria
	if(_progreso >= 1){
		
		_rana.y = _inicio_y;
		_rana._animacion = "aterrisar";
		_estado = 3;
		
	}

    break;
	case 3: // ATERRIZAJE
	
	if(_rana._animacion_terminada){

            _rana._animacion = "idle";

            // Registrar resultados del vuelo
            global.lansamiento_altura_maxima = _altura_salto;

            global.vuelo_completado = true;
            global.salto_curso = false;

            // Regresar al estado inicial
            _estado = 0;

            show_debug_message("Altura maxima: " + string(global.lansamiento_altura_maxima));

    }

}

#endregion