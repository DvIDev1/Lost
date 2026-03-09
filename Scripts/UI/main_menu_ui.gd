extends Control

@onready var anim_player = $AnimationPlayer
var MainMenuMusic = preload("res://Sound/Music/Main Menu/Nightlights(Main Menu).wav")

@onready var S4GLogo = $"S4G Logo"
@onready var WhiteScreen = $WhiteScreen
@onready var ButtonContainer = $MarginContainer/VBoxContainer/ButtonContainer

@onready var OptionMenu = $Options

func _process(delta: float) -> void:
	if visible:
		if Input.is_action_just_pressed("Esc"):
			ButtonContainer.show()
			OptionMenu.hide()
			$Credits.hide()
	
		if $Credits.visible:
			get_parent().get_tree().paused = true
		else:
			get_parent().get_tree().paused = false

func _ready() -> void:
	if (GameManager.splash_done):
		S4GLogo.hide()
		WhiteScreen.hide()
		anim_player.play("Intro")
		MusicPlayer._play_music(MainMenuMusic)
	else: 
		anim_player.play("Boot_Splash")


func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	if anim_name == "Boot_Splash":
		GameManager.splash_done = true
		S4GLogo.hide()
		WhiteScreen.hide()
		
		anim_player.play("Intro")
		MusicPlayer._play_music(MainMenuMusic)


func _on_options_pressed() -> void:
	ButtonContainer.hide()
	OptionMenu.show()

func _on_credits_pressed() -> void:
	print("Pressed")
	anim_player.play("Credits")
