extends PlayerState

@onready var runningParticles = $"../../RunningParticles"

func enter(previous_state_path: String, data := {}) -> void:
	player.animationPlayer.play("run")
	runningParticles.emitting = true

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
		
	if Input.is_action_just_pressed("Shift"):
		finished.emit(WALKING)
	elif not player.is_on_floor():
		finished.emit(FALLING)
	elif Input.is_action_just_pressed("Jump"):
		finished.emit(JUMPING)
	elif is_equal_approx(input_direction_x, 0.0):
		finished.emit(IDLE)

func exit() -> void:
	runningParticles.emitting = false
