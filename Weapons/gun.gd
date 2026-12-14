extends Weapon

@onready var raycast = $RayCast3D
@onready var particle = $GPUParticles3D
@onready var audio = $AudioStreamPlayer
const cooldown = 0.05
var timerl = cooldown

func _ready() -> void:
	visible = false

func shoot_pressed():
	on = true
	audio.play()
	
func shoot_released():
	on = false
	audio.stop()
	
func _physics_process(delta: float) -> void:
	if not Global.pause:
		if onhand and on:
			if timerl>0:
				timerl -= delta
			elif raycast.is_colliding():
				var object = raycast.get_collider()
				var normal = raycast.get_collision_normal()
				var pos = raycast.get_collision_point()
				var dupl = particle.duplicate()
				add_child(dupl)
				dupl.global_position = pos
				dupl.global_basis = Basis.looking_at(normal)
				dupl.emitting = true
				dupl.finished.connect(dupl.queue_free)
				if object is Pest:
					object.is_ded()
				if object is RigidBody3D:
					object.apply_impulse(-10*raycast.global_basis.z, pos-object.global_position)
				timerl = cooldown
	else:
		audio.stop()
