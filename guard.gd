extends CharacterBody2D


var player = null
var detect_num = 0
var caught = false
@export var rot :float = 0
var start


func _ready() -> void:
	start = global_position
	$scan_line.rotation_degrees = rot
	player = get_parent().get_node('player')
	#$eye_area_sprite.rotation_degrees = rot

func _physics_process(delta: float) -> void:


	
	$detection.value = detect_num
	
	if detect_num >0 or caught:
		look_at(player.global_position)
		rotation_degrees += rot
	else:
		rotate(0.008)
		#rotation = lerp(rotation,0.0,0.1)
		
	#rotation = lerp(rotation,rot,0.1)
	
	if detect_num >= 100:
		caught = true
		Music.change_track(preload("res://synth_theme.mp3"))
	
	#if not caught:
	#	if $scan_line.get_collider(0) != null and $scan_line.get_collider(0).name == 'player':
	#		player = $scan_line.get_collider(0)
	#	else:
	#		player = nullW
	
	if not $scan_line.is_colliding():
		detect_num = 0
	elif $scan_line.get_collider(0).name == 'player':
		if player.disguise == null:
			detect_num = 100
		else:
			if player.velocity > Vector2(0,0) or player.velocity < Vector2(0,0):
				detect_num += 0.5 #+ (player.velocity.x / 1000)
			else:
				detect_num -= 0.5
	if caught:
		var direction = global_position.direction_to(player.global_position)
		velocity = direction * 1000
		move_and_slide()
		
func _process(delta: float) -> void:
	if $scan_line.is_colliding():
		#$eyeline.points = [$scan_line.position, to_local($scan_line.get_collision_point(0))]
		$eyeline.set_point_position(0,$scan_line.position)
		$eyeline.set_point_position(1, to_local($scan_line.get_collision_point(0)))




func _on_catch_area_body_entered(body: Node2D) -> void:
	if body.name == 'player' and  caught:
		get_parent().reset()


func reset():
	global_position = start
	detect_num = 0
	caught = false
