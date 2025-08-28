extends Control


func _ready():
	MusicaFondo.reproducir("menu")


func _on_btn_jugar_pressed():
	get_tree().change_scene_to_file("res://Escenarios/pantalla_juego.tscn")

func _on_btn_elegir_nivel_pressed():
	get_tree().change_scene_to_file("res://Escenarios/SeleccionNivel.tscn")


func _on_btn_salir_pressed() -> void:
	get_tree().quit()
