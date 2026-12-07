#region Barra de lanzamiento
_contenedor_x = 110
_contenedor_y = 805

_barra_x = 135;
_barra_y = 856;

_barra_ancho = 504;
_barra_altura = 28;
#endregion
#region Indicador de la barra de lanzamiento

_indicador_x = _barra_x;
_indicador_y = 830;

_indicador_ancho = 12;
_indicador_alto = 100;

_indicador_spd = 100;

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