#region Barra de lanzamiento
_contenedor_x = 110 // x del marco
_contenedor_y = 805 // y del amrco

_barra_x = 135; // x de la barra
_barra_y = 856; // y de la barra

_barra_ancho = sprite_get_width(spr_barra_lansamiento);
_barra_altura = sprite_get_height(spr_barra_lansamiento);
#endregion
#region Indicador de la barra de lanzamiento

_indicador_x = _barra_x;
_indicador_y = 830; // y del indicador

_indicador_ancho = sprite_get_width(spr_indicador_lansamiento);
_indicador_alto = sprite_get_height(spr_indicador_lansamiento);

_indicador_spd = 500;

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