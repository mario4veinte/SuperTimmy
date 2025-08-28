extends CanvasLayer

func _ready():
	visible = false
	set_process_unhandled_input(true)

func _unhandled_input(event):
	if event.is_action_pressed("ui_cancel"):
		visible = not visible
		get_tree().paused = visible

func _on_btn_reiniciar_pressed():
	get_tree().paused = false 
	get_tree().reload_current_scene()


func _on_btn_menu_principal_pressed():
	get_tree().paused = false
	get_tree().change_scene_to_file("res://Escenarios/MenuPrincipal.tscn")


func _on_btn_reanudar_pressed() -> void:
	get_tree().paused = false
	visible = false
