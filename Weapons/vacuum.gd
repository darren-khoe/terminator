extends Weapon

@onready var particles = $GPUParticles3D
const strength = 2
var pest = []
func _ready() -> void:
	visible = false

func shoot_pressed():
	if on:
		on = false
	else:
		on = true

func _physics_process(delta: float) -> void:
	if not Global.pause:
		if onhand and on:
			particles.emitting = true
			for i in pest:
				i.invacuum = true
				var dir = global_position - i.global_position
				if dir.length()<1:
					pest.erase(i)
					i.is_ded()
				i.velocity += dir.normalized()*strength
		else:
			particles.emitting = false
			
func _on_area_3d_body_entered(body: Node3D) -> void:
	pest.append(body)

func _on_area_3d_body_exited(body: Node3D) -> void:
	body.invacuum = false
	pest.erase(body)
