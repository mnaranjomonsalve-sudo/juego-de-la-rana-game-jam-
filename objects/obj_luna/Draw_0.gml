draw_self();

if(_collision_rana == true){
	
	draw_set_alpha(_alpha);
	draw_set_color(c_black);
	
	if(alarm_get(0) == -1){
		
		alarm_set(0, 30);
		
	}
	
	draw_rectangle(0, 0, room_width, room_height, false);
	
	if(_alpha == 1){
		
		if(alarm_get(1) == -1){
			
			alarm_set(1, 30);
			
		}		
		
	}
}