extends Control

func _on_btn_nivel_1_pressed():
	get_tree().change_scene_to_file("res://Escenarios/pantalla_juego.tscn")

func _on_btn_nivel_2_pressed():
	get_tree().change_scene_to_file("res://Escenarios/pantalla_juego_2.tscn")

func _on_btn_nivel_3_pressed():
	get_tree().change_scene_to_file("res://Escenarios/pantalla_juego_3.tscn")


func _on_btn_regreso_pressed() -> void:
	get_tree().change_scene_to_file("res://Escenarios/MenuPrincipal.tscn")
