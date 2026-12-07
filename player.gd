extends CharacterBody2D

@export var speed = 1000
@export var friction = 0.8
@export var acceleration = 1
var money = 0
var weight = 0
var max_weight = 10

var disguise = null

func get_input():
	var input = Vector2()
	if Input.is_action_pressed('right'):
		input.x += 1
	if Input.is_action_pressed('left'):
		input.x -= 1
	if Input.is_action_pressed('down'):
		input.y += 1
	if Input.is_action_pressed('up'):
		input.y -= 1
	return input
	
func _physics_process(delta: float) -> void:
	print(velocity)
	if disguise != null:
		disguise.global_position = global_position
	var direction = get_input()
	$UI/money.text = str('$',money)
	$UI/weight.text = str(weight,'/',max_weight)

		

	if direction.length() > 0:
		velocity = velocity.lerp(direction.normalized() * (speed - (weight * 20)), acceleration)


	else:
		velocity = velocity.lerp(Vector2.ZERO, friction)


	if disguise != null:
		velocity /= 3
	if Input.is_action_pressed("sprint"):
		velocity *= 2


	move_and_slide()

	
