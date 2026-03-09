extends PlayerState

func enter(previous_state_path: String, data := {}) -> void:
	if player.is_on_floor() and player.is_on_wall():
		player.animationPlayer.play("wallhold")

func physics_update(_delta: float) -> void:
	var input_direction_x := Input.get_axis("Left", "Right")
	
	if Input.is_action_just_pressed("Left") or Input.is_action_just_pressed("Right") :
		player.velocity.x = 0
	
	player.velocity.x += (player.SPRINT_SPEED * player.Sprint_Acceleration) * input_direction_x
	player.velocity.x = clamp(player.velocity.x , -player.MAX_SPEEDRUN , player.MAX_SPEEDRUN)
	
	if not player.is_on_floor() :
		player.velocity += player.get_gravity() * _delta
	
	player.move_and_slide()
	
	if int(player.velocity.x) != 0 :
		player.rotation_degrees.y = 90.0 * clampf(player.velocity.x, -1 , 1)
	
	if not player.is_on_floor():
		finished.emit(FALLING)
	elif Input.is_action_just_pressed("Jump"):
		finished.emit(JUMPING)
	elif Operators.boolXOR(Input.is_action_pressed("Left") , Input.is_action_pressed("Right")):
		finished.emit(WALKING)
