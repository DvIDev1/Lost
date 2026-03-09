extends PlayerState

@onready var wallslideParticles =$"../../WallslideParticles"

func enter(previous_state_path: String, data := {}) -> void:
	player.animationPlayer.play("wallslide")
	wallslideParticles.emitting = true

func physics_update(_delta: float) -> void:
	
	var input_direction_x := Input.get_axis("Left", "Right")
	
	if Input.is_action_pressed("Shift") :
		player.velocity.x += (player.SPEED * player.Aerial_Acceleration) * input_direction_x
		player.velocity.x = clamp(player.velocity.x , -player.MAX_SPEED , player.MAX_SPEED)
	else :
		player.velocity.x += (player.SPRINT_SPEED * player.Aerial_Acceleration) * input_direction_x
		player.velocity.x = clamp(player.velocity.x , -player.MAX_SPEEDRUN , player.MAX_SPEEDRUN)
		
	if player.velocity.y <= 0:
		player.velocity.y += player.fall_gravity * _delta * player.wallslow
	else:
		player.velocity.y += player.fall_gravity * _delta
		
	if !player.is_on_wall():
		finished.emit(FALLING)
	
	player.move_and_slide()
	
	if Input.is_action_just_pressed("Jump"):
		player.queueJump = true
		player.jumpQueue.start()
	
	if Input.is_action_just_pressed("Jump"):
		if player.is_on_wall_only() :
			finished.emit(WALLJUMP)
	
	if player.queueJump and player.is_on_wall_only():
			player.queueJump = false
			finished.emit(WALLJUMP)
		
	if player.is_on_floor():
		if is_equal_approx(input_direction_x, 0.0):
			finished.emit(IDLE)
		elif Input.is_action_pressed("Shift"):
			finished.emit(RUNNING)
		else :
			finished.emit(WALKING)
func exit() -> void:
	wallslideParticles.emitting = false
