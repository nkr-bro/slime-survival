extends Node2D
var player_shop = false
var final = false
var wawe = 1
var day = 0
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass 

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("shop") and player_shop:
		$UI/ShopMenu.show()
		get_tree().paused = true
		
	$UI/Time.text = str(ceili($UI/change.time_left))
	if final:
		var e = get_tree().get_node_count_in_group("enemy") 
		$UI/final_todo.text = str("WAVE ", wawe, " / 3 | SLIMES LEFT: ", e)
		$UI/final_todo.show()
		
		if e == 0:
			if wawe < 3:
				wawe += 1
				final = false
				$UI/final_todo.hide()
				$UI/change.start(30)
			else:
				get_tree().change_scene_to_file("res://scene/control.tscn")
				


func _on_shop_body_entered(body: Node2D) -> void:
	if body.name == "player":
		player_shop = true


func _on_shop_body_exited(body: Node2D) -> void:
	if body.name == "player":
		player_shop = false
	

@onready var spawn = [
	$SPawntop,
	$Spawn,
	$left,
	$right,
]
func _on_change_timeout() -> void:
	match wawe:
		1 :
			spawn_wawe(20,40)
		2:
			spawn_wawe(40,60)
		3:
			spawn_wawe(60,100)
	$Spawner/Timer.stop()
	$UI/final_text.show()
	await get_tree().create_timer(2).timeout
	$UI/final_text.hide()
	final = true
	
func spawn_wawe(min,max):
	for i in randi_range(min,max):
		var p = spawn.pick_random()
		$Spawner.spawn_enemy(p.global_position)


func _on_day_timeout() -> void:
	day += 1
	if day >= 1:
		$UI/day_label.text = str("DAY:" , day)
		
