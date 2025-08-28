extends CharacterBody2D

@export var velocidad: float = 80.0
@export var lim_izq: float = -1000
@export var lim_der: float = 1000
var direccion: int = -1  # Comienza hacia la izquierda

@onready var ray_izquierda = $RayCastIzquierda
@onready var ray_derecha = $RayCastDerecha
@onready var sprite = $AnimatedSprite2D

func _ready():
	$Area2D.connect("body_entered", Callable(self, "_on_body_entered"))

func _physics_process(delta: float) -> void:
	velocity.x = direccion * velocidad
	velocity.y = 0  # Vuelo horizontal sin caída
	move_and_slide()

	if direccion == 1 and global_position.x>=lim_der:
		direccion = -1
	elif direccion == -1 and global_position.x<=lim_izq:
		direccion = 1

	sprite.flip_h = direccion == 1

func _on_body_entered(body):
	if body.is_in_group("personaje"):
		body.morir()
		get_tree().reload_current_scene()
