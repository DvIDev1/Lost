extends Node3D

func _ready():
	if(GameManager.game_started):
		start()
	
func _on_start_pressed():
	start()

func start():
	print("Start")
	var ingame_camera = $Preview.get_ingame_camera()
	
	GameManager.game_started = true
	
	$Camera.current = false
	$CanvasLayer/UI.hide()
	$"Border".set_collision_layer_value(1 , false)
	
	MusicPlayer._stop_music()
