extends CharacterBody2D

@onready var anim = $AnimatedSprite2D
var health = 100
var speed = 50
var player = null
var enemy = null
var is_dead = false
var on_zone = false
func _physics_process(delta: float) -> void:
	if is_dead:
		return
	if health <= 0:
		Global.gold_count += 1
		health = 0
		is_dead = true
		anim.play("death")
		Global.slimes_count += 1
		await anim.animation_finished 
		queue_free()
		return
	if player:
		var direction = (player.position - position).normalized()
		velocity = direction * speed
		move_and_slide()
		anim.play("walk")
		anim.flip_h = direction.x < 0 
	else:
		velocity = Vector2(0,0)
		anim.play("idle")
	

func _on_detector_body_entered(body: Node2D) -> void:
	if body.name == "player":
		player = body


func _on_detector_body_exited(body: Node2D) -> void:
	if body.name == "player":
		player = null


func _on_heatbox_body_entered(body: Node2D) -> void:
	if body.name == "enemy":
		enemy = body


func _on_heatbox_body_exited(body: Node2D) -> void:
	if body.name == "enemy":
		enemy = null

func _on_agreas_body_entered(body: Node2D) -> void:
	if body.name == "player":
		on_zone = true
		Global.player_help -= 2
		$damage_timer.start()
		

func take_damage(damage):
	health -= damage
	anim.modulate = Color(1.0,0.5,0.5)
	get_tree().create_timer(0.1).timeout
	anim.modulate = Color.WHITE


func _on_damage_timer_timeout() -> void:
	if on_zone and not is_dead:
		Global.player_help -= 2


func _on_agreas_body_exited(body: Node2D) -> void:
	if body.name == "player":
		on_zone = false
		$damage_timer.stop()
