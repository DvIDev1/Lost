extends PlayerState

@onready var walljumpParticles = $"../../WalljumpParticles"

func enter(previous_state_path: String, data := {}) -> void:
	
	player.doubleJump = false 
	player.velocity.y = player.jump_velocity
	player.velocity.x = (player.SPRINT_SPEED*  player.walljump_boost) * -player.direction
	
	player.animationPlayer.play("walljump")
	walljumpParticles.emitting = true

func physics_update(_delta: float) -> void:
	var input_direction_x := Input.get_axis("Left", "Right")
	if Input.is_action_pressed("Shift") :
		player.velocity.x += (player.SPEED * player.Aerial_Acceleration) * input_direction_x
		player.velocity.x = clamp(player.velocity.x , -player.MAX_SPEED , player.MAX_SPEED)
	else :
		player.velocity.x += (player.SPRINT_SPEED * player.Aerial_Acceleration) * input_direction_x
		player.velocity.x = clamp(player.velocity.x , -player.MAX_SPEEDRUN , player.MAX_SPEEDRUN)
		
	player.velocity.y += player.fall_gravity * _delta
	
	player.move_and_slide()
	
	if Input.is_action_just_pressed("Jump"):
		player.queueJump = true
		player.jumpQueue.start()
		
	
	if int(player.velocity.x) != 0 :
		player.rotation_degrees.y = 90.0 * clampf(player.velocity.x, -1 , 1)
	
	if Input.is_action_just_pressed("Jump") and player.is_on_wall_only() and input_direction_x != 0:
		finished.emit(WALLJUMP)
		
		
	if player.queueJump and player.is_on_floor():
		player.queueJump = false
		finished.emit(JUMPING) 	
		

	if player.velocity.y <= 0:
		finished.emit(FALLING)
		
	


func _on_jump_queue_timeout() -> void:
	player.queueJump = false
	
func exit() -> void:
	walljumpParticles.emitting = false
