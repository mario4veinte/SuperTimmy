extends CharacterBody2D

@export var velocidad: float = 60.0
@export var lim_izq: float = -1000
@export var lim_der: float = 1000
@export var direccion: int = -1
var y_fijo: float

@onready var ray_izquierda = $RayCastIzquierda
@onready var ray_derecha = $RayCastDerecha

func _ready():
	y_fijo = global_position.y  

func _physics_process(delta: float):
	velocity.x = direccion * velocidad
	velocity.y = 0  

	move_and_slide()

	# Fijamos la posición Y
	global_position.y = y_fijo

	# Cambiar dirección por coordenadas
	if direccion == 1 and global_position.x>=lim_der:
		direccion = -1
	elif direccion == -1 and global_position.x<=lim_izq:
		direccion = 1
