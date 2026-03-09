extends Control

@onready var container = $MarginContainer
@onready var player = $"../../Player"

var musicBus = AudioServer.get_bus_index("Music")

func _ready():
	$AnimationPlayer.play("RESET")

func resume():
	get_tree().paused = false
	$AnimationPlayer.play_backwards("blur")

func pause():
	get_tree().paused = true
	$AnimationPlayer.play("blur")

func input():
	if GameManager.game_started:
		if Input.is_action_just_pressed("Esc"):
			if $MarginContainer/MarginContainer.visible:
				$MarginContainer/MarginContainer.hide()
				$MarginContainer/VBoxContainer.show()
				return
			if get_tree().paused:
				resume()
			else:
				pause()


func _on_resume_pressed():
	resume()


func _on_quit_pressed():
	resume()
	GameManager.resetGame()
	get_tree().reload_current_scene()

func _process(delta):
	
	if LevelManager.PlayerSpawn == Vector3.ZERO :
		$MarginContainer/VBoxContainer/Checkpoint.hide()
	else :
		$MarginContainer/VBoxContainer/Checkpoint.show()
	
	if container.modulate.a != 0:
		show()
	else:
		hide()
	
	input()


func _on_restart_pressed() -> void:
	resume()
	get_tree().reload_current_scene()


func _on_restart_level_pressed() -> void:
	LevelManager.PlayerSpawn = Vector3(0,0,0)
	resume()
	get_tree().reload_current_scene()


func _on_options_pressed() -> void:
	$MarginContainer/MarginContainer.show()
	$MarginContainer/VBoxContainer.hide()
