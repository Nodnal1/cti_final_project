extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func play():
	$UI.show()
	$caught_sfx.play()
	$UI/AnimationPlayer.play("game_over")
	await $UI/AnimationPlayer.animation_finished
	$UI.hide()
