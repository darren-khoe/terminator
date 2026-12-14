extends Node3D
@onready var nav = $NavigationRegion3D
var initial = {}
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	for child in nav.get_children():
		if child is RigidBody3D:
			var childstate = child.global_transform
			initial[child] = childstate


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_control_2_reset() -> void:
	for child in initial:
		child.global_transform = initial[child]
