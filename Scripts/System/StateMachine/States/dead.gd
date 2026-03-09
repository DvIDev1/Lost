extends PlayerState

@onready var deathParticles = $"../../DeathDust"
@onready var playerModel = $"../../PlayerPlaceholder"

func enter(previous_state_path: String, data := {}) -> void:
	
	if previous_state_path != "Dead":
		deathParticles.emitting = true
	
	playerModel.visible = false
	GlobalOverlay.playDeath()


func _on_death_dust_finished() -> void:
	print("Death Restart")
	get_tree().reload_current_scene()
