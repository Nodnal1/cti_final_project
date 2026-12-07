extends CharacterBody2D


var player = null
var detect_num = 0
var caught = false
@export var rot :float = 0


func _ready() -> void:
	$scan_line.rotation_degrees = rot
	player = get_parent().get_node('player')
	#$eye_area_sprite.rotation_degrees = rot

func _physics_process(delta: float) -> void:
	$detection.value = detect_num
	
	if detect_num >0:
		look_at(player.global_position)
	else:
		rotation = lerp(rotation,0.0,0.1)
		
	#rotation = lerp(rotation,rot,0.1)
	
	if detect_num == 100:
		caught = true
	
	#if not caught:
	#	if $scan_line.get_collider(0) != null and $scan_line.get_collider(0).name == 'player':
	#		player = $scan_line.get_collider(0)
	#	else:
	#		player = null
	
	if not $scan_line.is_colliding():
		detect_num = 0
	else:
		if player.disguise == null:
			detect_num = 100
		else:
			if player.velocity > Vector2(0,0):
				detect_num += 0.8
			else:
				detect_num -= 0.5
	if caught:
		var direction = global_position.direction_to(player.global_position)
		velocity = direction * 800
		move_and_slide()
		
		
	





func _on_catch_area_body_entered(body: Node2D) -> void:
	if body.name == 'player' and  caught:
		get_tree().reload_current_scene()
