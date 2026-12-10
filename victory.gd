extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	$UI.visible = visible


func _on_quit_pressed() -> void:
	get_tree().change_scene_to_file("res://main_menu.tscn")


func _on_stay_pressed() -> void:
	hide()
