extends StaticBody2D
@onready var area = $Area2D
@onready var sprite = $Sprite2D
@onready var colision = $CollisionShape2D

var timer: SceneTreeTimer = null  

func _ready():
	area.connect("body_entered", Callable(self, "_on_body_entered"))

func _on_body_entered(body):
	if body.is_in_group("personaje") and not timer:
		timer = get_tree().create_timer(0.75)
		timer.timeout.connect(_desaparecer)

func _desaparecer():
	visible = false
	colision.disabled = true
