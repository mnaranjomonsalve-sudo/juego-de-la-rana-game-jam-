#region Actualizar tiempo

var _dt = delta_time / 1000000;

#endregion
#region Maquina de estados
switch(_estado_rana){

    case FASE_IDLE:
	
	    #region Selecionar animacion
	    
        if(sprite_index != _animacion_idle){
			
			sprite_index = _animacion_idle; 
			image_index = 0; 
			image_speed = 1;
			
		}
		
		#endregion
		#region rproduci el sonido de craor de la rana
		
		if(image_index >= image_number - 1 and _reproducir_croar = true){
			
			var _tono = random_range(0.90, 1.50);
			var _volumen = random_range(0.85, 1.50);
			
			audio_play_sound(sfx_rana_croar, 15, false, _volumen, 0, _tono);
			
			_reproducir_croar = false;
			
		}
		else{_reproducir_croar = true}
		
		#endregion
		#region Cuando se confirma el salto
        if(global.lansamiento_confirmado == true){

            var _potencia = clamp(global.lansamiento_potencia, 0, 11);
            var _presicion = global.lansamiento_presicion;

            var _elasticidad = max(0.1, 1 + ((_presicion - 1) * global._elasticidad));
			_resistencia_aire = 1 / max(global._aerodinamica, 0.1); // Calcular resistencia del aire
			
			var _potencia_salto = 0.30 + (0.70 * (_potencia / 11)); // Conserva minimo el 30% de fuerza para cuando se falla a la barra

            _fuerza_inicial = global._fuerza * (_potencia / 11) * _elasticidad; // Calcular fuerza inicial
			_fuerza_inicial = global._fuerza * _potencia_salto * _elasticidad; // Calcular fuerza inicial

            _velocidad_y = 0;
            _saltos_restantes = global._saltos_estra;
			
            _velocidad_caida_bonus = 5;

            _estado_rana = FASE_PREPARACION;

        }
		#endregion

    break;


    case FASE_PREPARACION:
	
        #region Seleccionar animacion
		
        if(sprite_index != _animacion_preparar){ 
			
			sprite_index = _animacion_preparar; 
			image_index = 0; 
			image_speed = 1; 
			
		} 
		
		#endregion
		#region Inicia a saltar cuando termina la animacion
        if(image_index >= image_number - 1){

            image_speed = 0;

            _velocidad_y = -_fuerza_inicial; // Aplicar impulso inicial
            _estado_rana = FASE_SALTO;
			
			#region sonido del salto
			
			audio_play_sound(sfx_rana_salto, 15, false);
			
			#endregion

        }
		#endregion

    break;


    case FASE_SALTO:
       
	   #region Seleccionar animacion	
	   
        if(sprite_index != _animacion_salto){ 
			
			sprite_index = _animacion_salto; 
			image_index = 0; 
			image_speed = 1; 
			
		}
		
	   #endregion
	   #region Logica del salto
		
        _velocidad_y *= exp(-_resistencia_aire * _dt); // Aplicar resistencia del aire
        _velocidad_y += _gravedad * _dt; // Aplicar gravedad

        y += _velocidad_y * _dt; // Actualizar posicion

        if(_velocidad_y >= 0){

            if(_saltos_restantes > 0){
				
				_estado_rana = FASE_SALTO_EXTRA

            }
            else{

                _estado_rana = FASE_CAIDA;

            }

        }
		
		#endregion

    break;
	
	case FASE_SALTO_EXTRA:
	
	#region Seleccionar animacion
		
    if(sprite_index != _animacion_preparar){ 
		
		sprite_index = _animacion_preparar; 
		image_index = 0; 
		image_speed = 1; 
			
	} 
		
	#endregion
	#region hace los multiples saltos al terminar la animacion
    if(image_index >= image_number - 1){
		
		#region El sonido del salto
		
		audio_play_sound(sfx_rana_salto, 15, false);
		
		#endregion
		
		image_speed = 0;
		if(sprite_index != _animacion_salto){sprite_index = _animacion_salto}
		
		_saltos_restantes --;

        var _fuerza_extra = _fuerza_inicial * _salto_extra; // Calcular fuerza adicional

        _velocidad_y -= _fuerza_extra; // Aplicar impulso automatico
		
		_estado_rana = FASE_SALTO;

    }
	#endregion
	break;

    case FASE_CAIDA:

    #region Seleccionar animacion	
			   
    if(sprite_index != _animacion_caer){ 
		
		sprite_index = _animacion_caer; 
		image_index = 0; 
		image_speed = 1; 
			
	}
        
	#endregion
	#region Logica de caida
    
	_velocidad_y *= exp(-_resistencia_aire * _dt); // Aplicar resistencia del aire
    _velocidad_y += _gravedad * _dt; // Aplicar gravedad
	_velocidad_caida_bonus += _velocidad_caida_bonus * 0.01
	
    y += (_velocidad_y * _dt) + _velocidad_caida_bonus; // Actualizar posicion

    if(y >= _inicio_y){
		
		y = _inicio_y;
        _velocidad_y = 0;

        _estado_rana = FASE_ATERRISASR;

    }
		
	#endregion

    break;
    case FASE_ATERRISASR:
	
	#region Seleccionar animacion	
		
    if(sprite_index != _animacion_aterrisar){ 
		
		sprite_index = _animacion_aterrisar; 
		image_index = 0; 
		image_speed = 1;
			
	}
		
	#endregion
	#region reinicia al aterrisar
    
	if(image_index >= image_number - 1){
		
		#region sonido del aterrisaje
			
		audio_play_sound(sfx_rana_aterrisa, 15, false);
		
		#endregion
		
		image_speed = 0;
		
		//global.vuelo_completado = true;
		global.lansamiento_confirmado = false;
			
		with(obj_barra_lansamiento){
			
			_indicador_x = _barra_x;
			_indicador_direccion = 1;
			
			_potencia = 0;
			_calidad = "";
			_presicion = 1;
				
		}
		
		_estado_rana = FASE_IDLE;
		
	}
	
	#endregion
    break;

}

#endregion