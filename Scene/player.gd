extends CharacterBody3D


const SPEED = 5.0
const JUMP_VELOCITY = 8
@onready var raycast = $Head/Camera3D/RayCast3D
@export var sensitivity = 0.005
@onready var Head = $Head
@onready var grabpos = $Head/Camera3D/Marker3D
@onready var camera = $Head/Camera3D
var holdobject = null
var currentweapon = 0

func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	global_position = Vector3(-20, 0, 0)

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseMotion:
		rotate_y(-event.relative.x*sensitivity)
		Head.rotation.x -= event.relative.y*sensitivity
		Head.rotation.x = clampf(Head.rotation.x, deg_to_rad(-90), deg_to_rad(90))
		
func _physics_process(delta: float) -> void:
	if not Global.pause:
		if not is_on_floor():
			velocity += get_gravity()*2 * delta

		# Handle jump.
		if Input.is_action_just_pressed("ui_accept") and is_on_floor():
			velocity.y = JUMP_VELOCITY

		# Get the input direction and handle the movement/deceleration.
		# As good practice, you should replace UI actions with custom gameplay actions.
		var input_dir := Input.get_vector("move_left", "move_right", "move_forward", "move_backward")
		var direction := (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
		if direction:
			velocity.x = direction.x * SPEED
			velocity.z = direction.z * SPEED
		else:
			velocity.x = move_toward(velocity.x, 0, SPEED)
			velocity.z = move_toward(velocity.z, 0, SPEED)
		
		move_and_slide()
		
		if holdobject != null:
			var displacement = 30*(grabpos.global_position - holdobject.global_position)
			var slow = -holdobject.linear_velocity*5
			holdobject.apply_central_force(20*(slow+displacement))
		
		if raycast.is_colliding():
			var object = raycast.get_collider();
			if Input.is_action_just_pressed("interact"):
				if holdobject == null:
					if object is RigidBody3D:
						holdobject = object
						holdobject.set_collision_layer_value(4, true)
						holdobject.set_collision_layer_value(1, false)
						holdobject.set_collision_mask_value(2, false)
						holdobject.gravity_scale = 0.0
						holdobject.lock_rotation = true
						if holdobject is ceiling_fan:
							holdobject.freeze = false
							holdobject.global_position.y -= 1
				else:
					holdobject.set_collision_layer_value(1, true)
					holdobject.set_collision_layer_value(4, false)
					holdobject.set_collision_mask_value(2, true)
					holdobject.gravity_scale = 4.0
					holdobject.lock_rotation = false
					holdobject = null
				
		if Input.is_action_just_pressed("throw"):
			if holdobject != null:
				holdobject.apply_central_impulse(-grabpos.global_transform.basis.z*20)
				holdobject.gravity_scale = 4.0
				holdobject.lock_rotation = false
				if holdobject is ceiling_fan:
					holdobject.freeze = false
					holdobject.angular_velocity = Vector3(0, 100.0, 0)
				holdobject.set_collision_layer_value(1, true)
				holdobject.set_collision_layer_value(4, false)
				holdobject.set_collision_mask_value(2, true)
				holdobject = null

func _on_main_menu_game_start() -> void:
	global_position = Vector3(-10, 0, 0)
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	camera.current = true


func _on_control_2_reset() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	global_position = Vector3(-20, 0, 0)
