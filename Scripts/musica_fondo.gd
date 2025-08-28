extends Node

var canciones = {
	"menu": preload("res://Sonidos/SUPER TIMMY - OST/SUPER TIMMY - OST/TIMMY SONG 1 (MENU).wav"),
	"nivel": preload("res://Sonidos/SUPER TIMMY - OST/SUPER TIMMY - OST/TIMMY SONG 1 (IN GAME).wav"),
	"intro": preload("res://Sonidos/SUPER TIMMY - OST/SUPER TIMMY - OST/SUPER TIMMY MAIN THEME.wav"),
	"victoria": preload("res://Sonidos/SUPER TIMMY - OST/SUPER TIMMY - OST/VICTORIA.wav")
}

var cancion_actual = ""

func reproducir(nombre):
	if cancion_actual == nombre:
		return  # ya está sonando

	var pista = canciones.get(nombre, null)
	if pista:
		$AudioStream.stream = pista
		$AudioStream.play()
		cancion_actual = nombre

func detener():
	$AudioStream.stop()
	cancion_actual = ""
