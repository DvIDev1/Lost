extends StaticBody3D

@export var activation_distance = 16

@onready var animPlayer = $AnimationPlayer
@onready var activeParticles = $ActiveParticle
@onready var player = $"../Player"

func _physics_process(delta: float) -> void:
	if position.distance_to(player.position) < activation_distance:
		animPlayer.play("active")
	
	else:
		animPlayer.play("RESET")
