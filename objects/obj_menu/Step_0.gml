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
	
	instance_deactivate_all(true);
	
}

#endregion
#region permite moverse entre las opciones

var _movx = keyboard_check_pressed(vk_right) - keyboard_check_pressed(vk_left);
var _movy = keyboard_check_pressed(vk_down) - keyboard_check_pressed(vk_up);

var _columna_limite = 4;
// AQUI con el selector de la tienda
if(_fila_actual == 1){_columna_limite = 4;}
else if(_fila_actual == 2){_columna_limite = 3}

if(_movx != 0){
	
	_columna_actual += _movx;
	_columna_actual = clamp(_columna_actual, 1, _columna_limite);
	
}

if(_movy != 0){
	
	_fila_actual += _movy;
	_fila_actual = clamp(_fila_actual, 1, 2);
	
}


#endregion