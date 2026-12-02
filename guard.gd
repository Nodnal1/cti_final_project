extends CharacterBody2D


var player = null
var detect_num = 0
var caught = false

func _physics_process(delta: float) -> void:
	$detection.value = detect_num
	if detect_num == 100:
		caught = true
	
	if $scan_line.get_collider() != null and $scan_line.get_collider().name == 'player':
		player = $scan_line.get_collider()
	else:
		player = null
	
	if player == null:
		detect_num = 0
	else:
		if player.disguise == null:
			detect_num = 100
		else:
			if player.velocity > Vector2(0.01,0.01):
				detect_num += 1
			else:
				detect_num -= 0.5
	if caught:
		var direction = global_position.direction_to(player.global_position)
		velocity = direction * 800
		move_and_slide()
		
		
	





func _on_catch_area_body_entered(body: Node2D) -> void:
	if body.name == 'player' and  caught:
		get_tree().reload_current_scene()
