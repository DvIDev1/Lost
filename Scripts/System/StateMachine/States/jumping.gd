extends PlayerState

@onready var jumpParticles =$"../../JumpParticles"

func enter(previous_state_path: String, data := {}) -> void:
	player.velocity.y = player.jump_velocity
	player.animationPlayer.play("leap")#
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
		jumpParticles.emitting = false
	
	if int(player.velocity.x) != 0 :
		player.rotation_degrees.y = 90.0 * clampf(player.velocity.x, -1 , 1)
		
	if Input.is_action_just_pressed("Jump"):
		player.queueJump = true
		player.jumpQueue.start()
		jumpParticles.emitting = false
		
	var velocity_dir = clamp(int(player.velocity.x) , -1 ,1)
		
	if player.queueJump and player.is_on_wall_only():
			finished.emit(WALLJUMP)
			jumpParticles.emitting = false
	
		
	if player.velocity.y <= 0:
		finished.emit(FALLING)
		jumpParticles.emitting = false
	elif Input.is_action_just_pressed("Jump"):
		if player.is_on_wall_only():
			finished.emit(WALLJUMP)
			jumpParticles.emitting = false
		elif player.doubleJump:
			finished.emit(DOUBLEJUMP)#
			jumpParticles.emitting = false
			
func exit() -> void:
	if player.queueJump and player.is_on_floor():
		finished.emit(JUMPING) 
		jumpParticles.emitting = false

func _on_jump_queue_timeout() -> void:
	player.queueJump = false
