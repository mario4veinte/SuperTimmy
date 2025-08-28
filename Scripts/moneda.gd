extends Node2D

signal recogida

@onready var area = $Area2D

func _ready() -> void:
	area.connect("area_entered", Callable(self, "_on_area_entered"))

func _on_area_entered(area):
	var body = area.get_parent()
	if body.is_in_group("personaje"):
		Sonidos.reproducir("moneda")
		emit_signal("recogida")
		queue_free()

func activar():
	self.visible = true
	self.set_process(true)
	self.set_physics_process(true)
	area.monitoring = true

func desactivar():
	self.visible = false
	self.set_process(false)
	self.set_physics_process(false)
	area.monitoring = false
