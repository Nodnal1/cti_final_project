extends Node2D

var bank = 99990
var player
var speed_cost = 250
var weight_cost = 500
var life_cost = 1500

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	player = get_parent().get_node('player')


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	$bank.text = str('Bank: $',bank)
	$speed_upgrade.text = str('Speed +250\n$',speed_cost)
	$buy_life.text = str('+1 Life\n$',life_cost)
	$weight_upgrade2.text = str('Max Weight +10\n$',weight_cost)
	$stats.text = str('--Player Stats--\n      x',player.lives,'\nSpeed - ',player.speed,'\nMax Weight - ',player.max_weight)

func sell():
	bank += player.money
	player.money = 0
	player.weight = 0
	for x in get_parent().get_node('artwork_items').get_children():
		x.show()

func _on_area_2d_body_entered(body: Node2D) -> void:
	sell()


func _on_speed_upgrade_pressed() -> void:
	if bank >= speed_cost:
		bank -= speed_cost
		player.speed += 250
		speed_cost = round(speed_cost * 1.5)
		$buy_sfx.play()


func _on_weight_upgrade_2_pressed() -> void:
	if bank >= weight_cost:
		bank -= weight_cost
		player.max_weight += 10
		weight_cost = round(weight_cost * 1.25)
		$buy_sfx.play()


func _on_buy_life_pressed() -> void:
	if bank >= life_cost:
		bank -= life_cost
		player.lives += 1
		life_cost = round(life_cost * 2)
		$buy_sfx.play()


func _on_key_1_pressed() -> void:
	if bank >= 5000:
		bank -= 5000
		get_parent().get_node('locked_bars').queue_free()
		get_parent().guard_level_up()
		$key1.hide()


func _on_key_2_pressed() -> void:
	if bank >= 10000:
		bank -= 10000
		get_parent().get_node('locked_bars2').queue_free()
		get_parent().guard_level_up()
		$key2.hide()


func _on_key_3_pressed() -> void:
	if bank >= 50000:
		bank -= 50000
		get_parent().get_node('locked_bars3').queue_free()
		get_parent().guard_level_up()
		$key3.hide()
