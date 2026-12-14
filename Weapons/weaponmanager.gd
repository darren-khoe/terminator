extends Node3D
@onready var gun  = $Gun
@onready var vacuum = $Vacuum
@onready var unarmed = $Unarmed
var currentweapon = unarmed

func _ready() -> void:
	currentweapon = unarmed
	
func _unhandled_input(event: InputEvent) -> void:
	if not Global.pause:
		if event.is_action_pressed("gun"):
			currentweapon.onhand = false
			currentweapon.visible = false
			currentweapon.on = false
			currentweapon = gun
		elif event.is_action_pressed("vacuum"):
			currentweapon.onhand = false
			currentweapon.visible = false
			currentweapon.on = false
			currentweapon = vacuum
		elif event.is_action_pressed("unarmed"):
			currentweapon.onhand = false
			currentweapon.visible = false
			currentweapon.on = false
			currentweapon = unarmed
		currentweapon.onhand = true
		currentweapon.visible = true
		if event.is_action_pressed("shoot"):
			currentweapon.shoot_pressed()
		if event.is_action_released("shoot"):
			currentweapon.shoot_released()
		
func _physics_process(delta: float) -> void:
	pass
