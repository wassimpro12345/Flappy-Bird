extends TileMapLayer




func _process(delta: float) -> void:
	position.x -= global.speed*delta




func _on_visible_on_screen_notifier_2d_screen_entered() -> void:
	get_parent().map_resp()


func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	queue_free()
