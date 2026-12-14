extends Control
@onready var canvas = $CanvasLayer
signal pause
signal unpause
signal reset
var yes = false


func _ready() -> void:
	visible = false
	canvas.visible = false

func _process(delta: float) -> void:
	pass

func _physics_process(delta: float) -> void:
	if yes:
		if Input.is_action_just_pressed("pause"):
			if Global.pause:
				Global.pause = false
				unpause.emit()
				canvas.visible = false
				visible = false
			else:
				Global.pause = true
				pause.emit()
				canvas.visible = true
				visible = false
		if Input.is_action_just_pressed("main"):
			reset.emit()
			Global.pause = false
	
func _on_main_menu_game_start() -> void:
	yes = true


func _on_reset() -> void:
	Global.pause = false
	visible = false
	canvas.visible = false


func _on_control_3_restart() -> void:
	reset.emit()
