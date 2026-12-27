extends CanvasLayer



func _on_texture_button_pressed() -> void:
	get_tree().paused = false
	$TextureRect.hide()
	get_tree().get_first_node_in_group('timer').start()
	get_tree().reload_current_scene()
	global.time = 0
	global.score = 0
	global.speed = 200
