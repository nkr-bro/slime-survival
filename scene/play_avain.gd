extends Button
@onready var label = $"../count"
@onready var label2 = $"../best"
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	label.text = str("SLIMES DEATH:" , Global.slimes_count)
	if Global.best >= Global.slimes_count:
		label2.text =  str("BEST:" , Global.best)
	elif Global.best < Global.slimes_count:
		Global.best = Global.slimes_count
		label2.text = str("BEST:" , Global.best)
		

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_pressed() -> void:
	Global.slimes_count = 0
	get_tree().change_scene_to_file("res://scene/map.tscn")


func _on_mainmenu_pressed() -> void:
	Global.slimes_count = 0
	get_tree().change_scene_to_file("res://scene/main.tscn")
