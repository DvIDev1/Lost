extends PlayerState

@onready var jumpQueue = $"../JumpQueue"

var fallTime = 0

func enter(previous_state_path: String, data := {}) -> void:
	fallTime = 0
	player.animationPlayer.play("fall")

func physics_update(_delta: float) -> void:
	var input_direction_x := Input.get_axis("Left", "Right")
	fallTime += _delta
	if Input.is_action_pressed("Shift") :
		player.velocity.x += (player.SPEED * player.Aerial_Acceleration) * input_direction_x
		player.velocity.x = clamp(player.velocity.x , -player.MAX_SPEED , player.MAX_SPEED)
	else :
		player.velocity.x += (player.SPRINT_SPEED * player.Aerial_Acceleration) * input_direction_x
		player.velocity.x = clamp(player.velocity.x , -player.MAX_SPEEDRUN , player.MAX_SPEEDRUN)
		
	
	if player.is_on_wall():
		finished.emit(WALL)
	else:
		player.velocity.y += player.fall_gravity * _delta
	
	player.move_and_slide()
	
	if int(player.velocity.x) != 0 :
		player.rotation_degrees.y = 90.0 * clampf(player.velocity.x, -1 , 1)
		
	if Input.is_action_just_pressed("Jump"):
		player.queueJump = true
		player.jumpQueue.start()
	
	if Input.is_action_just_pressed("Jump"):
		if player.is_on_wall_only() :
			finished.emit(WALLJUMP)
		elif player.doubleJump:
			finished.emit(DOUBLEJUMP)
			
	var velocity_dir = clamp(int(player.velocity.x) , -1 ,1)
	
	if player.queueJump and player.is_on_wall_only():
			player.queueJump = false
			finished.emit(WALLJUMP)
	
	if player.is_on_floor():
		player.doubleJump = false
		print("landed with fall time " + str(fallTime))
		if(fallTime >= player.maxFallTime):
			finished.emit(DEAD)
			return
		if player.queueJump:
			player.queueJump = false
			finished.emit(JUMPING) 
		elif is_equal_approx(input_direction_x, 0.0):
			finished.emit(IDLE)
		elif Input.is_action_pressed("Shift"):
			finished.emit(WALKING)
		else :
			finished.emit(RUNNING)

func _on_jump_queue_timeout() -> void:
	player.queueJump = false
