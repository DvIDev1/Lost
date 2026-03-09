extends Node

var game_started : bool

var splash_done : bool

func resetGame():
	game_started = false
	LevelManager.PlayerSpawn = Vector3.ZERO
