extends CharacterBody2D

@export var speed = 1000
@export var friction = 0.8
@export var acceleration = 1
var money = 0
var weight = 0
var max_weight = 30
var lives = 10


var disguise = null

func get_input():
	var input = Vector2()
	if Input.is_action_pressed('right'):
		input.x += 1
		$sprite.texture = preload("res://player_right.png")
	if Input.is_action_pressed('left'):
		input.x -= 1
		$sprite.texture = preload("res://player_left.png")
	if Input.is_action_pressed('down'):
		input.y += 1
		$sprite.texture = preload("res://player_front.png")
	if Input.is_action_pressed('up'):
		input.y -= 1
		$sprite.texture = preload("res://player_back.png")
	return input
	
func _physics_process(delta: float) -> void:
	$sprite/AnimationPlayer.speed_scale = velocity.length_squared() / 100000

	if disguise != null:
		disguise.global_position = global_position
	var direction = get_input()
	$UI/money.text = str('$',money)
	$UI/weight.text = str(weight,'/',max_weight)
	
		

	if direction.length() > 0:
		velocity = velocity.lerp(direction.normalized() * (speed - (weight * 20)/max_weight), acceleration)
		

	else:
		velocity = velocity.lerp(Vector2.ZERO, friction)
		$sprite/AnimationPlayer.stop()

	if velocity.length_squared() > 0.01:
		play_ani()

	if disguise != null:
		velocity /= 3
	if Input.is_action_pressed("sprint"):
		velocity /= 2


	move_and_slide()
func reset():
	money = 0
	weight = 0
	lives -= 1
	if lives <= 0:
		get_parent().get_node('defeat').show()
	disguise = null
	global_position = Vector2(11923,-4610)


func play_ani():
	if not $sprite/AnimationPlayer.is_playing():
		$sprite/AnimationPlayer.play("wobble")
	

func art_info(vis,artname='',money=0,weight=0):
	$UI/art_details.visible = vis
	$UI/art_details/art_name.text = str(artname)
	$UI/art_details/art_info.text = str('$',money,'   ',weight,'ibs')
