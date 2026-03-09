class_name breakable_platform extends StaticBody3D

@onready var animPlayer = $AnimationPlayer
@onready var collider = $Collider
@onready var player = $"../Player"
@onready var movablePlatformsParticles = $MovablePlatformsParticle

var inArea : bool
var respawned = true

func _physics_process(delta: float) -> void:
	
	if animPlayer.current_animation != "respawn":
		if inArea: 
			if player.position.y > position.y:
				animPlayer.play("break")
				movablePlatformsParticles.emitting = true
			else:
				animPlayer.stop()
				
		
	if respawned and !inArea:
		show()
		collider.disabled = false

func _on_area_3d_body_entered(body: Node3D) -> void:
	if body == player:
		inArea = true
		
func _on_area_3d_body_exited(body: Node3D) -> void:
	if body == player :
		inArea = false
		if animPlayer.current_animation != "respawn":
			animPlayer.stop()
			movablePlatformsParticles.emitting = false
		
func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	
	if anim_name == "respawn":
		respawned = true
		if !inArea:
			show()
			collider.disabled = false
			movablePlatformsParticles.emitting = false
			
	
	if anim_name == "break":
		respawned = false
		hide()
		collider.disabled = true
		animPlayer.play("respawn")
		
		
