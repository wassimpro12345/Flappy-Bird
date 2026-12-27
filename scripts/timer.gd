extends Control





func _on_timer_timeout() -> void:
	global.time += 1
	global.score += 0.1
	global.speed += 5
	$Label.text = 'Time :'+str(global.time) + '
	Score :'+str(int(global.score))
