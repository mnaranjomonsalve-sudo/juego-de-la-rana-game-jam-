if(_menu == true){

	var _ancho_marco = 85;
	var _altura_moscas = 120
	var _ancho_mosca = sprite_get_width(spr_moscas_individual);
	
	var x_marco = 66;
	var x_fuerza = 111;
	var x_elasticidad = 281
	var x_aherodinamica = 451
	var x_saltosextra = 621
	var x_regenerar_bonus = 366
	var x_recolector = 196;
	var x_reflejos = 536;
	
	var _altura_fila1 = 290
	var _altura_fila1_txt = 379;
	var _altura_fila2 = 475
	
	#region dibuja los graficos
	
	draw_sprite_ext(sprite_index, image_index, x_marco, 112, _ancho_marco, 106.25, image_angle, image_blend, image_alpha);
	draw_sprite_ext(sprite_index, image_index, x_marco, 712, _ancho_marco, 31.25, image_angle, image_blend, image_alpha);
	
	draw_sprite(spr_moscas, 0, 70, _altura_moscas); // moscas totales
	
	draw_sprite(spr_mejoras_fuerza, 0, x_fuerza, _altura_fila1); // fuerza
	   draw_sprite(spr_moscas_individual, 0, x_fuerza, _altura_fila1 + sprite_get_height(spr_mejoras_fuerza) + 1)
	
	draw_sprite(spr_mejoras_elasticidad, 0, x_elasticidad, _altura_fila1); // elasticidad
		draw_sprite(spr_moscas_individual, 0, x_elasticidad, _altura_fila1 + sprite_get_height(spr_mejoras_fuerza) + 1)
	
	draw_sprite(spr_mejoras_aherodinamica, 0, x_aherodinamica, _altura_fila1); // aerodinamica
		draw_sprite(spr_moscas_individual, 0, x_aherodinamica, _altura_fila1 + sprite_get_height(spr_mejoras_fuerza) + 1)
	
	draw_sprite(spr_mejoras_saltosextra, 0, x_saltosextra, _altura_fila1); // saltos extra
		draw_sprite(spr_moscas_individual, 0, x_saltosextra, _altura_fila1 + sprite_get_height(spr_mejoras_fuerza) + 1)
	
	draw_sprite(spr_mejoras_bonus, 0, x_regenerar_bonus, _altura_fila2) // regneracion de bonus
		draw_sprite(spr_moscas_individual, 0, x_regenerar_bonus, _altura_fila2 + sprite_get_height(spr_mejoras_fuerza) + 1)
		
	draw_sprite(spr_mejoras_moscas, 0, x_recolector, _altura_fila2); // Recolector de moscas
	    draw_sprite(spr_moscas_individual, 0, x_recolector, _altura_fila2 + sprite_get_height(spr_mejoras_moscas) + 1);
	
	draw_sprite(spr_mejoras_barra, 0, x_reflejos, _altura_fila2); // Reflejos
	    draw_sprite(spr_moscas_individual, 0, x_reflejos, _altura_fila2 + sprite_get_height(spr_mejoras_barra) + 1);
	 
	#endregion
	#region Dibuja los textos
	
	draw_set_color(c_yellow)
	draw_set_halign(fa_center);
	draw_set_font(fon_txt_bold_big);
	
	var _centro_display = 405
	
	draw_text(_centro_display, 50, "SHOP")
	
	draw_set_color(c_white);
    draw_set_halign(fa_left);
	draw_set_font(fon_txt_bold);
	
	var _moscas = string(global._moscas);
	var _sprite_whidth = sprite_get_width(spr_moscas)
	var _sprite_heigth = sprite_get_height(spr_moscas)
	
	draw_text(70 + _sprite_whidth + 8, _altura_moscas + (_sprite_heigth - string_height(_moscas)), _moscas)
	
	draw_text(x_fuerza + _ancho_mosca, _altura_fila1_txt, string(_precios_fuerza)); // Fuerza
	
  	draw_text(x_elasticidad + _ancho_mosca, _altura_fila1_txt, string(_precios_elasticidad));	// Elasticidad
	
	draw_text(x_aherodinamica + _ancho_mosca, _altura_fila1_txt, string(_precios_aerodinamica)); // Aerodinamica
	
	draw_text(x_saltosextra + _ancho_mosca, _altura_fila1_txt, string(_precios_saltosextra)); // Saltos extra
	
	draw_text(x_regenerar_bonus + _ancho_mosca, 564, string(_precios_recuperabonus)); // Bonus
	
	draw_text(x_recolector + _ancho_mosca, 564, string(_precios_recolector)); // Recolector

    draw_text(x_reflejos + _ancho_mosca, 564, string(_precios_reflejos)); // Reflejos
	
	#endregion

	
	draw_set_halign(fa_right);
	
	#endregion
	
}