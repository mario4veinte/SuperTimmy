extends Area2D

func _ready():
	connect("area_entered", Callable(self, "_on_area_entered"))

func _on_area_entered(area):
	var body = area.get_parent()
	if body.is_in_group("personaje"):
		body.morir()
		get_tree().reload_current_scene()
