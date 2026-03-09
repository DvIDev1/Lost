extends CharacterBody3D

@export var path : Path3D
@export var activation_distance = 15
@export var TimeToReach = 5
@export var backOut : bool

@onready var animPlayer = $AnimationPlayer
@onready var player = $"../Player"
@onready var moveParticles= $MoveParticles
@onready var moveParticlesPlayer = $"../Player/MoveParticles"


var onDest : bool

var destFocus = 0

var timer = 0

func _physics_process(delta: float) -> void:
		
	timer += delta
	var progress = timer / TimeToReach
	
	progress = clamp(progress , 0 , 1)
	
	var target_pos = path.position + path.curve.get_point_position(destFocus)
	position.x = Operators.ease_in_out_expo(position.x , target_pos.x ,progress)
	position.y = Operators.ease_in_out_expo(position.y , target_pos.y ,progress)
	if position.distance_to(player.position) < activation_distance:
		moveParticles.emitting = true
		moveParticlesPlayer.emitting = true
		
				
			#velocity = position.direction_to(target_pos) * position.distance_to(path.curve.get_point_position(destFocus)) * platform_speed 
	
	if position.round() == target_pos.round():
		onDest = true
			

	
	move_and_collide(velocity * delta)
	
	
	
func move():
	onDest = false
	if (destFocus + 1 >= path.curve.point_count):
		destFocus = 0
	
		
	else :
		destFocus += 1

func reset():
	onDest = false
	timer = 0
	destFocus = 0
	
func action():
	if onDest and position.distance_to(player.position) < activation_distance:
		timer = 0
		move()
		if backOut:
			$Timer.start()

#func _on_input_event(camera: Node, event: InputEvent, event_position: Vector3, normal: Vector3, shape_idx: int) -> void:
	#if event.is_action_pressed("Click") and onDest:
		#timer = 0
		#move()
		#if backOut:
			#$Timer.start()

func _on_timer_timeout() -> void:
	reset()
