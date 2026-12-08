extends Area2D

var entered = false
var player = null
@export var artname : String = ''
@export var money : float = 100.0
@export var weight : float = 10.0
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	$interact.visible = entered and player.disguise != self
	if Input.is_action_just_pressed("interact") and entered and visible:
		if player.weight + weight < player.max_weight:
			hide()
			player.money += money
			player.weight += weight


func _on_body_entered(body: Node2D) -> void:
	if not entered:
		player = body
		entered = true
		if visible:
			player.art_info(true,artname,money,weight)


func _on_body_exited(body: Node2D) -> void:
	if entered:
		entered = false
		player.art_info(false)
