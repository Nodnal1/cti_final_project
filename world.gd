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
