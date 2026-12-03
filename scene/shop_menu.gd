extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	hide()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_button_9_pressed() -> void:
	$".".hide()
	get_tree().paused = false


func _on_button_pressed() -> void:
	if Global.gold_count >= 2:
		Global.gold_count -=2
		Global.player_speed += 1
		print(Global.player_speed)

func _on_button_4_pressed() -> void:
	if Global.gold_count >= 3:
		Global.player_damage += 1
		Global.gold_count -= 3

@onready var Hitbox = $HitBox
func _on_button_2_pressed() -> void:
	if Global.gold_count >= 10:
		Global.gold_count  -= 10
		Global.attack_range += 2
		print(Global.attack_range)
