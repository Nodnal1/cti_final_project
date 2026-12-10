extends Node2D

var entered = false
var player
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Sprite2D.texture = [preload("res://trashcan.webp"),preload("res://plant.webp")].pick_random()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	$interact.visible = entered and player.disguise != self
	if Input.is_action_just_pressed("interact") and entered:
		if player.disguise != self:
			player.disguise = self
		else:
			player.disguise = null


func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.name == 'player' and not entered:
		entered = true
		player = body


func _on_area_2d_body_exited(body: Node2D) -> void:
	if body.name == 'player' and entered:
		entered = false
		player = body
