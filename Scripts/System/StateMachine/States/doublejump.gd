extends PlayerState

@onready var jumpParticles =$"../../JumpParticles2"

func enter(previous_state_path: String, data := {}) -> void:
	player.doubleJump = false
	player.velocity.y = player.jump_velocity
	player.animationPlayer.play("leap")
	jumpParticles.emitting = true

func physics_update(_delta: float) -> void:
	var input_direction_x := Input.get_axis("Left", "Right")
	if Input.is_action_pressed("Shift") :
		player.velocity.x += (player.SPEED * player.Aerial_Acceleration) * input_direction_x
		player.velocity.x = clamp(player.velocity.x , -player.MAX_SPEED , player.MAX_SPEED)
	else :
		player.velocity.x += (player.SPRINT_SPEED * player.Aerial_Acceleration) * input_direction_x
		player.velocity.x = clamp(player.velocity.x , -player.MAX_SPEEDRUN , player.MAX_SPEEDRUN)
	
	player.velocity.y += player.jump_gravity * _delta
		
	player.move_and_slide()
	
	if player.is_on_wall():
		finished.emit(WALL)
	
	if int(player.velocity.x) != 0 :
		player.rotation_degrees.y = 90.0 * clampf(player.velocity.x, -1 , 1)
		
	if Input.is_action_just_pressed("Jump"):
		player.queueJump = true
		player.jumpQueue.start()
		
	var velocity_dir = clamp(int(player.velocity.x) , -1 ,1)
		
	if player.queueJump and input_direction_x != 0 and player.is_on_wall_only():
			finished.emit(WALLJUMP)
		
	if input_direction_x == 0 or input_direction_x != velocity_dir:
		player.queueJump = false
		
	if player.velocity.y <= 0:
		finished.emit(FALLING)
	elif Input.is_action_just_pressed("Jump"):
		if player.is_on_wall_only() and input_direction_x != 0:
			finished.emit(WALLJUMP)

func exit() -> void:
	jumpParticles.emitting = false
	
