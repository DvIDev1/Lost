extends Control

var Master = AudioServer.get_bus_index("Master")

var MusicBus = AudioServer.get_bus_index("Music")

var SFXBus = AudioServer.get_bus_index("SFX")

var AmbienceBus = AudioServer.get_bus_index("Ambience")

@onready var MasterSlider = $MarginContainer/VBoxContainer/Master/MasterSlider

@onready var MusicSlider = $MarginContainer/VBoxContainer/Music/MusicSlider 

@onready var SFXSlider = $MarginContainer/VBoxContainer/SFX/SFXSlider

@onready var AmbienceSlider = $MarginContainer/VBoxContainer/Ambience/AmbienceSlider



func _on_master_volume_value_changed(value: float) -> void:
	AudioServer.set_bus_volume_db(Master , value)
	
	if value == MasterSlider.min_value:
		AudioServer.set_bus_mute(Master , true)
	else:
		AudioServer.set_bus_mute(Master , false)
	
func _on_music_volume_value_changed(value: float) -> void:
	AudioServer.set_bus_volume_db(MusicBus , value)
	
	if value == MusicSlider.min_value:
		AudioServer.set_bus_mute(MusicBus , true)
	else:
		AudioServer.set_bus_mute(MusicBus , false)

func _on_sfx_volume_value_changed(value: float) -> void:
	AudioServer.set_bus_volume_db(SFXBus , value)
	
	if value == SFXSlider.min_value:
		AudioServer.set_bus_mute(SFXBus , true)
	else:
		AudioServer.set_bus_mute(SFXBus , false)
	
func _on_ambience_volume_value_changed(value: float) -> void:
	AudioServer.set_bus_volume_db(AmbienceBus , value)
	
	if value == AmbienceSlider.min_value:
		AudioServer.set_bus_mute(AmbienceBus , true)
	else:
		AudioServer.set_bus_mute(AmbienceBus , false)


func _on_visibility_changed() -> void:
	if visible:
		MasterSlider.value = AudioServer.get_bus_volume_db(Master)
		MusicSlider.value = AudioServer.get_bus_volume_db(MusicBus)
		SFXSlider.value = AudioServer.get_bus_volume_db(SFXBus)
		AmbienceSlider.value = AudioServer.get_bus_volume_db(AmbienceBus)
		


func _on_fullscreen_toggled(toggled_on: bool) -> void:
	if toggled_on:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN)
	else:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED)
