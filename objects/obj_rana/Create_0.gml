
#region Animaciones

_animacion_idle = spr_rana_idle;
_animacion_preparar = spr_rana_salto_preparacion;
_animacion_salto = spr_rana_salto;
_animacion_caer = spr_rana_caida;
_animacion_aterrisar = spr_rana_aterrisar;

_animacion_terminada = false;

sprite_index = _animacion_idle; 

image_index = 0;
image_speed = 1;

#endregion

#region Estados de la rana

#macro FASE_IDLE 0
#macro FASE_PREPARACION 1
#macro FASE_SALTO 2
#macro FASE_CAIDA 3
#macro FASE_ATERRISASR 4
#macro FASE_SALTO_EXTRA 5

_estado_rana = FASE_IDLE;

#endregion


#region Estadisticas de la rana

global._fuerza = 450; // Interviene en la velocidad inicial
global._elasticidad = 1; // Efecto de la precision
global._aerodinamica = 1; // Reduce la resistencia a la _gravedad
global._saltos_estra = 0; // Saltos adicionales disponibles

#endregion
#region configuracion Fisica

_gravedad = 900; // gravedad
_salto_extra = 0.60; // Fuerza conservada por cada salto adicional

_velocidad_y = 0;
_velocidad_caida_bonus = 5;
_fuerza_inicial = 0;
_resistencia_aire = 0;

_inicio_y = y;

_saltos_restantes = global._saltos_estra; // cuantos saltos le quedan a la rana en este salto

#endregion
#region // vairable de la musica

_reproducir_croar = true;

#endregion