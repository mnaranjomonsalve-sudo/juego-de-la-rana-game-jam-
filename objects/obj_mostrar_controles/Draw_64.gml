#region Creditos

draw_set_alpha(1);
draw_set_color(c_white);
draw_set_halign(fa_center);
draw_set_valign(fa_middle);
draw_set_font(fon_txt_bold)

var _texto = 

"Z/Space: Jump/ Select\n\n"+
"Enter: Open/Close Menu";


var _x_centro = display_get_gui_width() / 2
var _y_centro = display_get_gui_height() / 2

draw_text(_x_centro, _y_centro, _texto);

#endregion