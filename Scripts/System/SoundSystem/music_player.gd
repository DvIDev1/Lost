extends AudioStreamPlayer

const tutorialMusic = preload("res://Sound/Music/Song 1.wav")

func _play_music(music: AudioStream, volume: = 0.0):
	if stream == music:
		return
	
	stream = music
	volume_db = volume
	play()

func playTutorialMusic() :
	_play_music(tutorialMusic)	

func _stop_music() :
	stream = null	
