extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	print('ah')
	Music.change_track(preload("res://mystery_theme.mp3"))


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func reset():
	Music.change_track(preload("res://mystery_theme.mp3"))
	
	for x in get_children():
		if x.has_method('reset'):
			x.reset()
	for x in $artwork_items.get_children():
		x.show()
	$gameover.play()


func _on_teleport_1_body_entered(body: Node2D) -> void:
	if body.name == 'player':
		body.global_position = Vector2(11923,-4610)
		if $artwork_items/holy_grail.visible == false:
			$victory.show()


func _on_teleport_2_body_entered(body: Node2D) -> void:
	if body.name == 'player':
		body.global_position = Vector2(7646,-1253)



func guard_level_up():
	for x in get_children():
		if 'guard' in x.name:
			x.speed *= 1.5
			x.scale *= 1.25
			x.target += 800
