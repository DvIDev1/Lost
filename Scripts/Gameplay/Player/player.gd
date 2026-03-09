class_name Player extends CharacterBody3D

@export var SPEED = 3.0
@export var SPRINT_SPEED = 5.0 
@export var MAX_SPEED = 5 
@export var MAX_SPEEDRUN = 10.0 

@export var jump_height = 6
@export var jump_time_to_peak : float
@export var jump_time_to_descent : float

@export_range(0 ,  1) var Acceleration = 0.5 
@export_range(0 ,  1) var Sprint_Acceleration = 0.75 

@export var walljump_boost = 1.5
@export var refresh_boost = 1.2

@export_range(0 ,  1) var Aerial_Acceleration = 0.2 
@export var BONUS_GRAVITY = 2.0

@onready var jump_velocity : float = (2.0 * jump_height) / jump_time_to_peak
@onready var jump_gravity : float = (-2.0 * jump_height) / (jump_time_to_peak * jump_time_to_peak)
@onready var fall_gravity : float = (-2.0 * jump_height) / (jump_time_to_descent * jump_time_to_descent)

@onready var animationPlayer = $PlayerPlaceholder/AnimationPlayer
var doubleJump : bool

var queueJump : bool
@onready var jumpQueue = $StateMachine/JumpQueue

@onready var StateMachine = $StateMachine

@onready var playerModel = $PlayerPlaceholder

@export var maxFallTime = 1.70

@export_range(0 , 1) var wallslow = 0.30

@export var platform_range = 30.0

var direction : int

var nearPlatforms : Array[Node3D]

func _ready() -> void:
	playerModel.visible = true
	GlobalOverlay.playDeath(true)

func die():
	StateMachine.state.finished.emit("Dead")


func _on_area_3d_body_entered(body: Node3D) -> void:
	if body != self:
		die()
		
func _physics_process(delta: float) -> void:
	direction = rotation_degrees.y / 90.0
	direction = clamp(direction , -1 , 1)

	if getNearestPlatform() != null:
		GlobalOverlay.indicator.show()
		GlobalOverlay.indicator.position = get_parent().get_viewport().get_camera_3d().unproject_position(getNearestPlatform().position)
		if Input.is_action_just_pressed("Action"):
			getNearestPlatform().action()
	else: 
		GlobalOverlay.indicator.hide()
	
	
func getNearestPlatform():
	nearPlatforms.clear()
	for platform in get_parent().get_children():
		if(platform.is_in_group("Movable_Platform") and platform is CharacterBody3D):
			var platform_3d = platform as CharacterBody3D
			if !nearPlatforms.has(platform) && position.distance_to(platform_3d.position) < platform_range:
				nearPlatforms.insert(nearPlatforms.size(), platform)
	
	var oldDistance = platform_range
	var closest_platform : Node3D
	
	for p in nearPlatforms:
		
		var distance = position.distance_to(p.position)
		var closest = distance < oldDistance
		
		if(closest):
			closest_platform = p
			oldDistance = distance
	
	return closest_platform
