#region Referencia a la rana

_rana = obj_rana;

#endregion
#region Estado del vuelo

// 0 = Esperando lanzamiento
// 1 = Preparacion
// 2 = Vuelo
// 3 = Aterrizaje

_estado = 0;

_tiempo_estado = 0;

#endregion
#region Configuracion del salto

_potencia = 0;
_presicion = 0;

_altura_base = 180; // Altura base del salto en pixeles

_altura_salto = 0; // Resultados del lanzamiento

_duracion_vuelo = 1; // Duracion del vuelo

_inicio_y = 0; // Posicion inicial de la rana

#endregion
#region Globales

global.salto_curso = false;
global.vuelo_completado = false;

global.lansamiento_altura_maxima = 0;

#endregion