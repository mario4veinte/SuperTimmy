extends Control


func _ready():
	MusicaFondo.reproducir("victoria")



func _on_btn_menu_pressed():
	get_tree().change_scene_to_file("res://Escenarios/MenuPrincipal.tscn")

func _on_btn_salir_pressed():
	get_tree().quit()
