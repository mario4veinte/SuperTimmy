extends Node2D


func _input(event):
	if event is InputEventKey or event is InputEventMouseButton:
		get_tree().change_scene_to_file("res://Escenarios/MenuPrincipal.tscn")


func _on_timer_timeout() -> void:
	get_tree().change_scene_to_file("res://Escenarios/MenuPrincipal.tscn")
