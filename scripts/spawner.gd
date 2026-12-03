extends Node2D
@export var  enemy_scene:  PackedScene 

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_timer_timeout() -> void:
	for i in range(randi_range(5,10)):
		var enemy = enemy_scene.instantiate()
		enemy.position = global_position + Vector2(randf_range(-50,50),randf_range(-50,50))
		get_parent().add_child(enemy)
		
func spawn_enemy(position:Vector2):
	var enemy = enemy_scene.instantiate()
	get_parent().add_child(enemy)
	enemy.global_position = position
