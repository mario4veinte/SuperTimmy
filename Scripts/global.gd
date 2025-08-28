extends Node

var nivel_actual = 1
var nivel_maximo = 3

func cargar_siguiente_nivel():
	nivel_actual += 1
	if nivel_actual > nivel_maximo:
		get_tree().change_scene_to_file("res://Escenarios/FinalJuego.tscn") 
	else:
		var ruta = "res://Escenarios/pantalla_juego_%d.tscn" % nivel_actual
		get_tree().change_scene_to_file(ruta)
