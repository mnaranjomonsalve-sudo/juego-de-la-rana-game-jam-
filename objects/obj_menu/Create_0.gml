#macro SPRITE 0
#macro PRECIO 1
#macro NIVEL 2
#macro DESCRIPCION 3
#macro INDICE 4
#macro NIVL_MAX 5

#macro FUERZA 0
#macro ELASTICIDAD 1
#macro AERODINAMICA 2
#macro SALTOS_EXTRA 3
#macro RECUPERAR_BONUS 4
#macro RECOLECTOR 5
#macro REFLEJOS 6
#macro MAS_BONUS 7

_menu = false;

#region posicion actual

_fila_actual = 1;
_columna_actual = 0;

#endregion
#region arrais, sprite, precio, nivel

_mejoras = [
	[
		[spr_mejoras_fuerza, 40, 1, "Strength: Increase the power of each launch.", 0, 11],
		[spr_mejoras_elasticidad, 100, 1, "Elasticity: Good launches give the frog more power.", 1, 7],
		[spr_mejoras_aherodinamica, 160, 1, "Aerodynamics: Lose less speed while flying.", 2, 8],
		[spr_mejoras_saltosextra, 500, 1, "Extra Jumps: Jump again while falling.", 3, 4]
	],
	[
		[spr_mejoras_bonus, 1500, 1, "Bonus Reset: Get checkpoint bonuses again.", 4, 2],
		[spr_mejoras_moscas, 300, 1, "Fly Collector: Earn more flies from checkpoints.", 5, 8],
		[spr_mejoras_barra, 250, 1, "Reflexes: Make the launch bar move slower.", 6, 7],
		[spr_mejoras_mas_bonus, 250, 1, "More Bonus: Get bigger first-time rewards.", 7, 8]
	]
];

#endregion
/*

_mejoras = [
	[
		[spr_mejoras_fuerza, 40, 1, "Strength: Increase the power of each launch.", 0, 11],
		[spr_mejoras_elasticidad, 100, 1, "Elasticity: Good launches give the frog more power.", 1, 11],
		[spr_mejoras_aherodinamica, 160, 1, "Aerodynamics: Lose less speed while flying.", 2, 11],
		[spr_mejoras_saltosextra, 500, 1, "Extra Jumps: Jump again while falling.", 3, 4]
	],
	[
		[spr_mejoras_bonus, 1500, 1, "Bonus Reset: Get checkpoint bonuses again.", 4, 2],
		[spr_mejoras_moscas, 1550, 1, "Fly Collector: Earn more flies from checkpoints.", 5, 11],
		[spr_mejoras_barra, 250, 1, "Reflexes: Make the launch bar move slower.", 6, 11],
		[spr_mejoras_mas_bonus, 1500, 1, "More Bonus: Get bigger first-time rewards.", 7, 11]
	]
];