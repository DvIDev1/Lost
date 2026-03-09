extends StaticBody3D

@onready var animPlayer = $AnimationPlayer
@onready var activeParticles = $ActiveParticle

func checkpoint_active() -> void:
	animPlayer.play("active")
	activeParticles.emitting = true
