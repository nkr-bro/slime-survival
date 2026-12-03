extends CharacterBody2D

enum{
	DOWN,
	UP,
	LEFT,
	RIGHT
}
var can_move = true
@onready var animplayer = $AnimationPlayer
@onready var anim = $AnimatedSprite2D
@onready var hplabel = $hplabel
@onready var damage_radius = $HitBox/CollisionShape2D.shape.radius
var idle_dir = 1
var is_dead = false


func _physics_process(delta: float) -> void:
	if is_dead:
		return
	elif Global.player_help <= 0:
		is_dead = true
		animplayer.stop()
		anim.play("death")
		await anim.animation_finished
		Global.player_help = 100
		Global.attack_range = 0
		Global.player_damage = 20
		Global.gold_count = 0
		get_tree().change_scene_to_file("res://scene/g_ameower.tscn")
		return
	if not can_move:
		return
	run()
	if Input.is_action_just_pressed("attack"):
		attack()
	elif Input.is_action_pressed("up"):
		up()
	elif Input.is_action_pressed("down"):
		Down()
	elif Input.is_action_pressed("left"):
		left()
	elif Input.is_action_pressed("right"):
		right()
	else:
		idle() 
	move_and_slide()
		
func run():
	if Input.is_action_pressed("run"):
		Global.player_speed = 200
	else:
		Global.player_speed = 100
func up():
	animplayer.play("Up")
	velocity = Vector2(0,-Global.player_speed)
	idle_dir = UP
func Down():
	animplayer.play("Down")
	velocity = Vector2(0,Global.player_speed)
	idle_dir = DOWN
func left():
	anim.flip_h = true
	animplayer.play("front") 
	velocity = Vector2(-Global.player_speed,0)
	idle_dir = LEFT
func right():
	anim.flip_h = false
	animplayer.play("front")
	velocity = Vector2(Global.player_speed,0)
	idle_dir = RIGHT  
func idle():
	velocity.x = 0
	velocity.y = 0
	if velocity.x == 0 and velocity.y == 0:
		match idle_dir:
			DOWN:
				animplayer.play("idle_down")
			UP:
				animplayer.play("idle_up")
			RIGHT:
				anim.flip_h = false
				animplayer.play("idle_front")
			LEFT:
				anim.flip_h = true
				animplayer.play("idle_front")
				
				
				
				
func attack():
	$HitBox/CollisionShape2D.shape.radius = damage_radius+ Global.attack_range
	can_move = false
	velocity.x = 0
	velocity.y = 0
	if velocity.x == 0 and velocity.y == 0:
		match idle_dir:
			DOWN:
				animplayer.play("attack_down")
			UP:
				animplayer.play("attack_up")
			RIGHT:
				anim.flip_h = false
				animplayer.play("attack_right")
			LEFT:
				anim.flip_h = true
				animplayer.play("attack_left")
	await animplayer.animation_finished
	can_move = true
	


func _on_hit_box_body_entered(body: Node2D) -> void:
	if body.is_in_group("enemy"):
		body.take_damage(Global.player_damage)
		$Hit.play()
		
		
func _on_timer_timeout() -> void:
	if Global.player_help < 100:
		Global.player_help += 1
		hplabel.show()
		await get_tree().create_timer(2).timeout
		hplabel.hide()
