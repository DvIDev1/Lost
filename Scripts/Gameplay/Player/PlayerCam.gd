extends CharacterBody3D

@export var FocusedCharacter : CharacterBody3D

@export var xOffset : Vector3
@export var yOffset : Vector3

@export var camera_speed = 3.0 

func _physics_process(delta: float) -> void:
	
	var focusPos = FocusedCharacter.position
	
	velocity.x = position.direction_to(focusPos).x * position.distance_to(focusPos) * camera_speed
	velocity.y = position.direction_to(focusPos + yOffset).y * position.distance_to(focusPos) * camera_speed
	move_and_slide()

func get_camera():
	return self
