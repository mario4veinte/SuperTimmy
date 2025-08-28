extends Node

var sonidos = {
	"salto": preload("res://Sonidos/SUPER TIMMY - OST/SUPER TIMMY - OST/SALTO.wav"),
	"muerte": preload("res://Sonidos/SUPER TIMMY - OST/SUPER TIMMY - OST/MUERTE.wav"),
	"moneda": preload("res://Sonidos/SUPER TIMMY - OST/SUPER TIMMY - OST/MONEDA.wav"),
	"bandera": preload("res://Sonidos/SUPER TIMMY - OST/SUPER TIMMY - OST/BANDERA.wav"),
	"walljump": preload("res://Sonidos/SUPER TIMMY - OST/SUPER TIMMY - OST/REBOTE PARED.wav")
}

var reproductor := AudioStreamPlayer.new()

func _ready():
	add_child(reproductor)

func reproducir(nombre: String):
	if sonidos.has(nombre):
		reproductor.stream = sonidos[nombre]
		reproductor.volume_db = -25  
		reproductor.play()
