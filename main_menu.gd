extends Node3D
signal game_start
@onready var camera = $Camera3D
@onready var label = $CanvasLayer/Control/Label
@onready var play = $CanvasLayer/Control/Button
@onready var canvas = $CanvasLayer
var angle = 0
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	visible = true
	camera.current = true
	global_position = Vector3(0, 2, 4)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	rotate_y(0.005)


func _on_button_pressed() -> void:
	canvas.visible = false
	game_start.emit()


func _on_control_2_reset() -> void:
	visible = true
	canvas.visible = true
	camera.current = true
	global_position = Vector3(0,2,4)
