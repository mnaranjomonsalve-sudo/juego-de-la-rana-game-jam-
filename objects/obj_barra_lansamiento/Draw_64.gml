draw_set_color(c_white);
draw_set_alpha(1);

draw_sprite(spr_contenedor_lansamiento, 0, _contenedor_x, _contenedor_y);
draw_sprite(spr_barra_lansamiento, 0, _barra_x, _barra_y);

if(global.lansamiento_confirmado == false){
	
	draw_sprite(spr_indicador_lansamiento, 0, _indicador_x, _indicador_y);
	
}