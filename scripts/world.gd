extends Node2D


func map_resp():
	var maps = ["res://scenes/map.tscn"]
	var add_map = maps.pick_random()
	var new_map = load(add_map).instantiate()
	new_map.position = Vector2(822,0)
	add_child(new_map)


func _ready() -> void:
	get_tree().paused = true
	$Camera2D/Control2.show()
	$Camera2D/CanvasLayer.hide()
	
	
	
