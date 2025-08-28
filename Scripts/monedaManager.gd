extends Node

const CANTIDAD_MONEDAS := 10
var monedas_activas := []
var monedas_recolectadas := 0

@onready var label_contador = get_parent().get_node("CanvasLayer/Label")
@onready var contenedor_banderas := get_parent().get_node("ContenedorBanderas")
var bandera_aleatoria: Node = null

func _ready():
	activar_monedas_aleatorias(CANTIDAD_MONEDAS)
	seleccionar_bandera_aleatoria()

func activar_monedas_aleatorias(cantidad: int):
	var monedas_crudas = get_tree().get_nodes_in_group("moneda")
	var monedas := []

	for moneda in monedas_crudas:
		if moneda != null and is_instance_valid(moneda) and moneda.has_method("activar"):
			monedas.append(moneda)

	for moneda in monedas:
		moneda.desactivar()

	monedas.shuffle()
	monedas_activas = monedas.slice(0, cantidad)

	for moneda in monedas_activas:
		moneda.activar()
		moneda.connect("recogida", Callable(self, "_on_moneda_recolectada"))
	
	label_contador.text = "Monedas: 0 / %d" % CANTIDAD_MONEDAS

func seleccionar_bandera_aleatoria():
	var banderas = contenedor_banderas.get_children()
	banderas.shuffle()

	for i in range(banderas.size()):
		if i == 0:
			bandera_aleatoria = banderas[i]
		else:
			banderas[i].queue_free()

func _on_moneda_recolectada():
	monedas_recolectadas += 1
	label_contador.text = "Monedas: %d / %d" % [monedas_recolectadas, CANTIDAD_MONEDAS]
	hacer_parpadear_label()

	if monedas_recolectadas >= CANTIDAD_MONEDAS and bandera_aleatoria:
		_cambiar_color_dorado() 
		bandera_aleatoria.permitir_cambio()
		bandera_aleatoria.reproducir_animacion()

func _cambiar_color_dorado():
	label_contador.modulate = Color(1.0, 0.84, 0.0)  

func hacer_parpadear_label():
	var tween = create_tween()
	tween.set_loops(2)
	tween.tween_property(label_contador, "modulate:a", 0.0, 0.25)
	tween.tween_property(label_contador, "modulate:a", 1.0, 0.25)
