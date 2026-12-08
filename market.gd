extends Node2D

var bank = 9999990
var player
var speed_cost = 25
var weight_cost = 50
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	player = get_parent().get_node('player')


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	$bank.text = str('Bank: $',bank)
	$speed_upgrade.text = str('Speed +250\n$',speed_cost)
	$weight_upgrade2.text = str('Max Weight +10\n$',weight_cost)
	$stats.text = str('--Player Stats--\nSpeed - ',player.speed,'\nMax Weight - ',player.max_weight)

func sell():
	bank += player.money
	player.money = 0
	player.weight = 0
	for x in get_parent().get_node('artwork_items').get_children():
		if x.visible == false:
			x.queue_free()


func _on_area_2d_body_entered(body: Node2D) -> void:
	sell()


func _on_speed_upgrade_pressed() -> void:
	if bank >= speed_cost:
		bank -= speed_cost
		player.speed += 250
		speed_cost = round(speed_cost * 1.5)


func _on_weight_upgrade_2_pressed() -> void:
	if bank >= weight_cost:
		bank -= weight_cost
		player.max_weight += 10
		weight_cost = round(weight_cost * 1.25)
