extends CharacterBody2D


var player = null
var detect_num = 0
var caught = false
@export var rot :float = 0
var start
var speed = 2500
var target = 2317

func _ready() -> void:
	start = global_position
	$scan_line.rotation_degrees = rot
	player = get_parent().get_node('player')
	#$eye_area_sprite.rotation_degrees = rot

func _physics_process(delta: float) -> void:

	$scan_line.target_position = Vector2(target,-5)
	
	$detection.value = detect_num
	
	if detect_num >0 or caught:
		$scan_line.look_at(player.global_position)
		rotation_degrees += rot
		
	else:
		$scan_line.rotate(0.008)
		$sprite/AnimationPlayer.stop()
		$sprite.rotation = 0
	
	if $scan_line.rotation_degrees >= 360:
		$scan_line.rotation_degrees = 0
		
	if $scan_line.rotation_degrees > 315 or $scan_line.rotation_degrees < 45:
		$sprite.texture = preload("res://guard_right.webp")
	elif $scan_line.rotation_degrees > 45 and $scan_line.rotation_degrees < 135:
		$sprite.texture = preload("res://guard_front.webp")
	elif $scan_line.rotation_degrees > 135 and $scan_line.rotation_degrees < 225:
		$sprite.texture = preload("res://guard_left.webp")
	elif $scan_line.rotation_degrees > 225 and $scan_line.rotation_degrees < 315:
		$sprite.texture = preload("res://guard_back.webp")
	
	if detect_num >= 100:
		caught = true
		play_ani()
		Music.change_track(preload("res://synth_theme.mp3"))
	
	if not $scan_line.is_colliding():
		detect_num = 0
	elif $scan_line.get_collider(0) != null and $scan_line.get_collider(0).name == 'player':
		if player.disguise == null:
			detect_num = 100
		else:
			if player.velocity > Vector2(0,0) or player.velocity < Vector2(0,0):
				detect_num += 0.5 #+ (player.velocity.x / 1000)
			else:
				detect_num -= 0.5
	if caught:
		var direction = global_position.direction_to(player.global_position)
		velocity = direction * speed
		move_and_slide()
		
func _process(delta: float) -> void:
	$scan_line.force_update_transform()
	
	if $scan_line.is_colliding():
		#$eyeline.points = [$scan_line.position, to_local($scan_line.get_collision_point(0))]
		$eyeline.set_point_position(0,$scan_line.position)
		$eyeline.set_point_position(1, to_local($scan_line.get_collision_point(0)))




func _on_catch_area_body_entered(body: Node2D) -> void:
	if body.name == 'player' and  caught:
		get_parent().reset()


func reset():
	$scan_line.enabled = false
	detect_num = 0
	caught = false
	global_position = start
	$scan_line.enabled = true

	
func play_ani():
	if not $sprite/AnimationPlayer.is_playing():
		$caught_sfx.play()
		$sprite/AnimationPlayer.play("wobble")
