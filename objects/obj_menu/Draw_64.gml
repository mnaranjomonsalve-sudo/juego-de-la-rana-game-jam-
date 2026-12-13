if(_menu == true){
	
	draw_set_alpha(1);
	draw_set_color(c_white);
	draw_set_halign(fa_left);
	draw_set_valign(fa_top);
	draw_set_font(fon_txt_bold);
	
	#region Varible locales

	var _ancho_marco = 85;
	var _altura_moscas_total = 120
	var _ancho_mosca = sprite_get_width(spr_moscas_individual);
	
	var x_marco = 66;
	var y_marco_principal = 112
	var y_marco_descripcion = 712;
	
	var _x = 111;
	var _diferencia = 170;
	var _y = 290;
	
	var _moscas = string(global._moscas);
	var _sprite_whidth = sprite_get_width(spr_moscas)
	var _sprite_heigth = sprite_get_height(spr_moscas)
	
	var _color = c_white;
	
	#endregion
	#region Dibuja los graficos
	
	#region Dibuja el recuadro donde estara la tienda
	
	draw_sprite_ext(sprite_index, image_index, x_marco, y_marco_principal, _ancho_marco, 106.25, image_angle, image_blend, image_alpha); // Dibuja la el marco de la tienda
	draw_sprite_ext(sprite_index, image_index, x_marco, y_marco_descripcion, _ancho_marco, 31.25, image_angle, image_blend, image_alpha); // Dibuja la seccion de los textos
	
	#endregion
	#region Dibuja y escribe el dinero total

	draw_sprite(spr_moscas, 0, 70, _altura_moscas_total); // moscas totales
	
	draw_set_color(c_white);
    draw_set_halign(fa_left);
	draw_set_font(fon_txt_bold);
	
	draw_text(70 + _sprite_whidth + 8, _altura_moscas_total + (_sprite_heigth - string_height(_moscas)), _moscas)
	
	#endregion
	
	#region Dibujar mejoras
	
	for(var i = 0; i < 2; i++){
		for(var j = 0; j < 4; j++){
			
			#region locales
			
			var _mejora = _mejoras[i][j];
			var _sprite = _mejora[SPRITE];
			var _precio_txt = string(_mejora[PRECIO]);
			var _nivel_txt = string(_mejora[NIVEL]);
			var _descripcion = _mejora[DESCRIPCION];
			var _indice = _mejora[INDICE];
			var _nivel_max = _mejora[NIVL_MAX];
			var _alpha = 1
			
			#endregion
			#region decide el color de la mejora en base a su nivel (amarillo, nivel max) tambien decide si su nivel se escribira por el numero o por MAX si esta su maximo nivel
			
			if(_mejora[NIVEL] >= _nivel_max){_color = c_yellow; _nivel_txt = "MAX"}
			else{_color = c_white}
			draw_set_color(_color);
			
			#endregion
			#region Si es la mejora que reativa los bonus, decide cual sera su alfa, 1 si hay alguna mejora sin bonus, y 0.5 si todas tienen bonus
			
			if(_indice == RECUPERAR_BONUS){
				
				var _todos = true;
				
				with(obj_registros){if(_bonus == false){_todos = false;}}
				if(_todos = true){_alpha = 0.5}
								
			}
			
			#endregion
			#region Calcula el x de cada mejora
			
			_x = 111 + (j * _diferencia);
			
			#endregion
			#region Dibuja el esprite de la mejora con el color y el alpha correspondientes
			
			draw_sprite_ext(_sprite, 0, _x, _y, image_xscale, image_yscale, image_angle, _color, _alpha);
			
			#endregion
			#region Calcula laaltura de las moscas
			
			var _altura_mosca = _y + sprite_get_height(_sprite) + 1;
			
			#endregion
			#region Dibuja la mosca que indica el precio y escribe el precio
			
			draw_sprite(spr_moscas_individual, 0, _x, _altura_mosca);
			draw_text(_x + _ancho_mosca, _altura_mosca, _precio_txt);
			
			#endregion
			#region Escribe el nivel sol y solo si no es la mejora de recuperar los bonus (esa no tiene nivel, solo sube el precio)
			
			if(_indice != RECUPERAR_BONUS){draw_text(_x + _ancho_mosca, _altura_mosca + string_height(_precio_txt), "Nvl: " + _nivel_txt);}
			
			#endregion
			#region Dibuja el marco que indica cual es la mejora selecionada
			
			if(_fila_actual == i + 1 and _columna_actual == j){
				
				draw_set_colour(c_white);
				draw_sprite(spr_marco_seleccion, 0, _x, _y);
				draw_text(x_marco + 8, y_marco_descripcion + 8, _descripcion);
				
			}
			
			#endregion
			
		}
		
		_y += 185;
		
	}
	
	#endregion
	
	#endregion
	#region Dibuja el titulo
	
	#region Escribe el titulo de la tienda
	
	draw_set_color(c_yellow)
	draw_set_halign(fa_center);
	draw_set_font(fon_txt_bold_big);
	
	var _centro_display = 405
	
	draw_text(_centro_display, 50, "SHOP")
	
	#endregion
	
	#endregion

	
}
