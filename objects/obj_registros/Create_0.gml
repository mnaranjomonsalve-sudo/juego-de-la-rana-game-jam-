image_alpha = 1;

_bonus = true;
_dar = true;
_valor = 5;

global.efecto_bonus = 0.5;
global.moscas_extra = 0;

_x_random1 = irandom_range(0, room_width);
_x_random2 = irandom_range(0, room_width);
_x_random3 = irandom_range(0, room_width);
_x_random4 = irandom_range(0, room_width);
_x_random5 = irandom_range(0, room_width);

_frame = 0;

_moscas = true;

alarm_set(0, 30);