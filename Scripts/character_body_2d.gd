class_name Protagonista extends CharacterBody2D

const SPEED = 150.0
const JUMP_VELOCITY = -270.0
const WALL_JUMP_PUSH = 200.0 # Fuerza horizontal del Wall-Jump
const WALL_JUMP_LOCK_TIME = 0.2 # Tiempo en segundos de bloqueo de controles después del Wall-Jump

signal saltando
signal sumaMoneda

@onready var aspecto: AnimatedSprite2D = $AnimatedSprite2D
@onready var wall_check_left: RayCast2D = $WallCheckLeft
@onready var wall_check_right: RayCast2D = $WallCheckRight

var can_move: bool = true # Variable para bloquear el movimiento temporalmente
var wall_jump_timer: float = 0.0 # Contador para el tiempo de bloqueo
var muerto := false


func _physics_process(delta: float) -> void:
	# Agregar gravedad
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Contador de bloqueo tras Wall-Jump
	if wall_jump_timer > 0:
		wall_jump_timer -= delta
		if wall_jump_timer <= 0:
			can_move = true # Rehabilita el movimiento

	# Salto normal
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY
		Sonidos.reproducir("salto")
		saltando.emit()

	# Wall Jump (empujando en dirección opuesta)
	if Input.is_action_just_pressed("ui_accept") and not is_on_floor():
		if wall_check_left and wall_check_left.is_colliding():
			velocity.y = JUMP_VELOCITY
			velocity.x = WALL_JUMP_PUSH  # Empuja a la derecha
			Sonidos.reproducir("walljump")
			block_movement() # Bloquea movimiento temporalmente
		elif wall_check_right and wall_check_right.is_colliding():
			velocity.y = JUMP_VELOCITY
			velocity.x = -WALL_JUMP_PUSH # Empuja a la izquierda
			Sonidos.reproducir("walljump")
			block_movement() # Bloquea movimiento temporalmente

	# Movimiento lateral solo si no está bloqueado
	if can_move:
		var direction := Input.get_axis("ui_left", "ui_right")
		if direction:
			velocity.x = direction * SPEED
			aspecto.animation = "corriendo"
			aspecto.flip_h = velocity.x < 0
		else:
			velocity.x = move_toward(velocity.x, 0, SPEED)
			aspecto.animation = "parado"

	# Animaciones en el aire
	if not is_on_floor():
		aspecto.animation = "salto" if velocity.y < 0 else "caida"

	# Movimiento del personaje
	move_and_slide()

	#  Movimiento con la plataforma móvil
	if is_on_floor():
		var collision = get_slide_collision(0)
		if collision:
			var plataforma = collision.get_collider()
			if plataforma and plataforma.is_in_group("plataforma_movil"):
				global_position += plataforma.velocity * delta



# Función para bloquear el movimiento por un tiempo tras el Wall-Jump
func block_movement():
	can_move = false
	wall_jump_timer = WALL_JUMP_LOCK_TIME
	


func _on_area_2d_area_entered(area: Area2D) -> void: #funcion para detectar que entra en el area de la moneda
	if area.is_in_group("moneda"):
		sumaMoneda.emit()
		
func morir():
	if muerto:
		return
	muerto = true

	Sonidos.reproducir("muerte")
	can_move = false
	aspecto.play("morir") 
	await get_tree().create_timer(1.5).timeout
	get_tree().reload_current_scene()
