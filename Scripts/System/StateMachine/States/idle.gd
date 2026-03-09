extends PlayerState

func enter(previous_state_path: String, data := {}) -> void:
	player.velocity.x = 0.0
	player.animationPlayer.play("idle")

func physics_update(_delta: float) -> void:
	if not player.is_on_floor() :
		player.velocity += player.get_gravity() * _delta
	
	player.move_and_slide()
	
	if not player.is_on_floor():
		finished.emit(FALLING)
	elif Input.is_action_just_pressed("Jump"):
		finished.emit(JUMPING)
	elif Operators.boolXOR(Input.is_action_pressed("Left") , Input.is_action_pressed("Right")):
		finished.emit(RUNNING)
	
	
