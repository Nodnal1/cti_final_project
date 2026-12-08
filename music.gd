extends Node

var music_player = AudioStreamPlayer2D.new()


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	add_child(music_player)
	music_player.process_mode = Node.PROCESS_MODE_ALWAYS
	music_player.stream = preload("res://main_menu_theme.mp3")
	music_player.autoplay = true
	music_player.playing = true
	music_player.bus = 'music'
	music_player.attenuation =0
	music_player.volume_db = 5
	music_player.max_distance = 99999999999
	print('music playing')
	


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func change_track(track):
	if track != music_player.stream:
		music_player.playing = false
		music_player.process_mode = Node.PROCESS_MODE_ALWAYS
		music_player.stream = track
		music_player.autoplay = true
		music_player.playing = true
		music_player.bus = 'music'
		music_player.attenuation =0
		print('music playing')
