extends StaticBody3D

@export var respawnTime : float

@onready var player = $"../Player"
@onready var animPlayer = $AnimationPlayer
@onready var model = $Star
@onready var starParticles =$StarParticles

func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	if anim_name == "respawn":
		model.show()

func _on_area_3d_body_entered(body: Node3D) -> void:
	starParticles.emitting = true
	animPlayer.play("respawn")
	
	if visible:
		player.doubleJump = true
	
	model.hide()
