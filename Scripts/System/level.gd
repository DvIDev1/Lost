extends Node

func _ready() -> void:
	
	if LevelManager.PlayerSpawn != Vector3.ZERO:
		$Player.position = LevelManager.PlayerSpawn
	
		$CameraMan.position.x = LevelManager.PlayerSpawn.x
		$CameraMan.position.y = LevelManager.PlayerSpawn.y
	
func get_camera():
	return $CameraMan.get_camera()
