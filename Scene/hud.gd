extends Control
@onready var counter = $pestcounter

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	visible = false


# Called every frame. 'delta' is the elapsed time since the previous frame.

func _on_pestspawner_change_counter(count) -> void:
	counter.text = "Pests Remaining: " + str(count)


func _on_main_menu_game_start() -> void:
	visible = true


func _on_control_2_pause() -> void:
	visible = false


func _on_control_2_unpause() -> void:
	visible = true


func _on_control_2_reset() -> void:
	visible = false
