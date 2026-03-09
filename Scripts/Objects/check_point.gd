extends StaticBody3D

@onready var CheckPointActive = $CheckPointGrafitti

func enable_checkpoint() -> void:
	print("checkpoint at " + str(position))
	LevelManager.PlayerSpawn = position
	$CheckPointGrafitti.checkpoint_active()
	
func _on_area_3d_body_entered(body: Node3D) -> void:
	
	enable_checkpoint()
