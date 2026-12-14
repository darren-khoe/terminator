extends Node3D

var pestarr = []
var win = false
signal win_condition
signal pest_removed
signal change_counter(num: int)
const pest_scene = preload("res://Pest/pest.tscn")
var pest_count = 25
var spawn_loc := PackedVector3Array([Vector3(22, 0, 22), Vector3(3, 0, -7), Vector3(22, 0, -14), Vector3(22, 0, 3), Vector3(0, 0, 20)])
func _ready():
	win = false
	global_position = Vector3(0, 0, 5)
	for i in range(pest_count):
		var pest = pest_scene.instantiate()
		add_child(pest)
		pestarr.append(pest)
		pest.global_position = global_position
		pest.tree_exited.connect(_on_pest_removed)
		pest.ded.connect(_on_pest_ded)
		


func _on_pest_removed() -> void:
	pass

func _process(delta: float) -> void:
	pass
	

func _on_main_menu_game_start() -> void:
	win = false
	pest_count = 0
	for i in pestarr:
		i.queue_free()
	pestarr.clear()
	for n in spawn_loc:
		for i in range(5):
			pest_count+=1
			var pest = pest_scene.instantiate()
			add_child(pest)
			pest.global_position = n
			pestarr.append(pest)
			pest.tree_exited.connect(_on_pest_removed)
			pest.ded.connect(_on_pest_ded)
	change_counter.emit(pest_count)

func _on_pest_spawn_new() -> void:
	pass


func _on_control_2_reset() -> void:
	win = false
	for i in pestarr:
		i.queue_free()
	pestarr.clear()
	global_position = Vector3(0, 0, 5)
	for i in range(pest_count):
		var pest = pest_scene.instantiate()
		add_child(pest)
		pestarr.append(pest)
		pest.global_position = global_position
		pest.tree_exited.connect(_on_pest_removed)
		pest.ded.connect(_on_pest_ded)

func _on_pest_ded(pest: Variant) -> void:
	pest_count -= 1
	change_counter.emit(pest_count)
	pestarr.erase(pest)
	pest.queue_free()
	if pest_count<=0 and not win:
		win_condition.emit()
		win = true
