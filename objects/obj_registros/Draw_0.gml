draw_self();

draw_set_color(c_white);
draw_set_alpha(1);
draw_set_halign(fa_right);
draw_set_font(fon_txt_bold);

draw_text(810, y + 6, string(y) + "m");

if(_moscas == false){exit;}
	
draw_sprite(spr_moscas, _frame, _x_random1, y)
draw_sprite(spr_moscas, _frame, _x_random2, y)
draw_sprite(spr_moscas, _frame, _x_random3, y)
draw_sprite(spr_moscas, _frame, _x_random4, y)
draw_sprite(spr_moscas, _frame, _x_random5, y)