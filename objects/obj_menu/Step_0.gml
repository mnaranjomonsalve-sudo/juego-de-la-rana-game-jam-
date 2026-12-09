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