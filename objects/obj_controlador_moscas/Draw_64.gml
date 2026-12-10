draw_set_colour(c_white);
draw_set_halign(fa_left);
draw_set_font(fon_txt_bold)

draw_sprite(sprite_index, image_index, 0, 0);

var _moscas = string(global._moscas);
draw_text(sprite_width + 8, sprite_height - string_height(_moscas), _moscas)

draw_set_halign(fa_right);