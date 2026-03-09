extends Area3D

@onready var player = $"../Player"

func _on_body_entered(body: Node3D) -> void:
	if body == player:
		GlobalOverlay.playEnd()
