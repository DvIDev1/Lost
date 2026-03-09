extends Control

@onready var animator =  $AnimationPlayer
@onready var rect = $ColorRect
@onready var indicator = $Indicator

func _process(delta: float) -> void:
	if rect.color.a != 0:
		rect.show()
	else:
		rect.hide()
		

func playEnd():
	animator.play("End")	

func playDeath(reverse = false):
	if reverse:
		animator.play_backwards("Death")
	else:
		animator.play("Death")


func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	if anim_name == "End":
		GameManager.resetGame()
		get_tree().reload_current_scene()
