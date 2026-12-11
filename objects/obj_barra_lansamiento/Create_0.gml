display_set_gui_size(810, 1080)

#region Barra de lanzamiento
_contenedor_x = 110 // x del marco
_contenedor_y = 855 // y del amrco 805

_barra_x = 135; // x de la barra
_barra_y = 906; // y de la barra 856

_barra_ancho = sprite_get_width(spr_barra_lansamiento);
_barra_altura = sprite_get_height(spr_barra_lansamiento);
#endregion
#region Indicador de la barra de lanzamiento

_indicador_x = _barra_x;
_indicador_y = 880; // y del indicador 830

_indicador_ancho = sprite_get_width(spr_indicador_lansamiento);
_indicador_alto = sprite_get_height(spr_indicador_lansamiento);

global._indicador_spd = 1009;

// 1 derecha
// -1 izquerda 
_indicador_direccion = 1;

#endregion
#region Resultado
_potencia = 0;
_calidad = "";
_presicion = 1;
#endregion
#region globales

global.lansamiento_confirmado = false;
global.lansamiento_potencia = 0;
global.lansamiento_calidad = "";
global.lansamiento_presicion = 1;

#endregion