extends CharacterBody2D


var gravity = 250
var jump = -150

func _physics_process(delta):
	$AnimatedSprite2D.play("fly")
	if not is_on_floor() and not is_on_wall() and not is_on_ceiling():
		velocity.y += gravity*delta
		if $AnimatedSprite2D.rotation_degrees < 50:
			$AnimatedSprite2D.rotation_degrees += 0.5
	else:
		get_tree().paused = true
		get_tree().get_first_node_in_group('timer').stop()
		get_tree().get_first_node_in_group('losse').show()
		$AudioStreamPlayer.playing = true
		global.time = 0
		global.score = 0
	
	if Input.is_action_just_pressed("jump"):
		velocity.y = jump
		if $AnimatedSprite2D.rotation_degrees >= -20:
			$AnimatedSprite2D.rotation_degrees -= 50
		
		
	
	
	move_and_slide()
