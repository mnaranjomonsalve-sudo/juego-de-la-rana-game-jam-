#region varaibles

_rana = obj_rana;
_record = 0;

#endregion
#region lista de puntos de control

global._registros = ds_list_create()
ds_list_clear(global._registros);

var _diferencia = 0

for(var i = 1; i <= 42; i ++){
	
	ds_list_add(global._registros, 9500 - _diferencia)
	
	_diferencia += 200
	
}

#endregion
#region Crear puntos de control

for(var i = 1; i < ds_list_size(global._registros) - 1; i ++){

    var _registro = ds_list_find_value(global._registros, i);

    var _instancia = instance_create_layer(0, _registro, "instance_registros", obj_registros);
	
    _instancia._valor = 5 * i;

}

#endregion
#region limpia la lista

ds_list_clear(global._registros);

#endregion