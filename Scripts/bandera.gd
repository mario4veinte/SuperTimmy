extends Area2D

var puede_cambiar_de_nivel := false

func _ready():
	connect("area_entered", Callable(self, "_on_area_entered"))

func permitir_cambio():
	puede_cambiar_de_nivel = true

func reproducir_animacion():
	if has_node("AnimatedSprite2D"):
		$AnimatedSprite2D.play("activar")

func _on_area_entered(area):
	if area.get_parent().is_in_group("personaje") and puede_cambiar_de_nivel:
		Sonidos.reproducir("bandera")
		Global.cargar_siguiente_nivel()
