extends Control
var win = false
signal restart
@onready var canvas = $CanvasLayer
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	visible = false
	canvas.visible = false
	win = false

func _process(delta: float) -> void:
	if win:
		if Input.is_action_just_pressed("main"):
			restart.emit()
			Global.pause = false
			win = false
			visible = false
			canvas.visible = false
	else:
		visible = false
		canvas.visible = false

func _on_pestspawner_win_condition() -> void:
	visible = true
	canvas.visible = true
	win = true


func _on_control_2_reset() -> void:
	visible = false
	canvas.visible = false
	win = false


func _on_restart() -> void:
	visible = false
	canvas.visible = false
	win = false
