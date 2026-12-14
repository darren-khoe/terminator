class_name Pest
extends CharacterBody3D
signal ded(pest)
@onready var navigation_agent = $NavigationAgent3D
@onready var raycast = $RayCast3D
@onready var animation = $Sketchfab_Scene2/AnimationPlayer
const fleespeed = 10.0
enum state {IDLE, FLEE}
var invacuum = false
var fleeing = false
var is_dead = false
var player = null
var dest = Vector3.ZERO
var currentstate = state.IDLE
var pos = global_position
signal spawn_new
func is_ded():
	if not is_dead:
		ded.emit(self)
		is_dead = true
func new_dest():
	var map = navigation_agent.get_navigation_map()
	dest = NavigationServer3D.map_get_random_point(map, navigation_agent.navigation_layers, true)
	var path = NavigationServer3D.map_get_path(map, global_position, dest, true)
	if path.is_empty():
		return
	var end = path[-1]
	navigation_agent.set_target_position(end)
	if false:
		raycast.rotate_object_local(Vector3.UP, randf_range(0, deg_to_rad(360)))
		raycast.force_raycast_update()
		if raycast.is_colliding():
			dest = global_position.lerp(raycast.get_collision_point(), 0.5)
		navigation_agent.set_target_position(dest)
func _ready():
	pass
	
func _physics_process(delta: float) -> void:
	if not Global.pause:
		if not invacuum:
			if player!=null or fleeing:
				animation.play("giant_cockroach_armature|walking")
				currentstate = state.FLEE
				if pos == global_position:
					new_dest()
				pos = global_position
				fleeing = true
				if navigation_agent.is_navigation_finished():
					if player == null:
						fleeing = false
						if false:
							velocity.x = 0
							velocity.z = 0
						new_dest()
					else:
						new_dest()
				else:
					var localdest = navigation_agent.get_next_path_position() - global_position
					velocity.x = localdest.normalized().x*fleespeed
					velocity.z = localdest.normalized().z*fleespeed
			else:
				currentstate = state.IDLE
				animation.stop()
				velocity.x = 0
				velocity.z = 0
			if not is_on_floor():
				velocity += get_gravity()*4*delta
			if velocity.length()>1:
				look_at(velocity+global_position)
		move_and_slide()
		for i in get_slide_collision_count():
			var coll = get_slide_collision(i)
			var collider = coll.get_collider()
			if collider is RigidBody3D:
				if collider.linear_velocity.length()>6 or collider.angular_velocity.length()>0.1:
					is_ded()
		
func _on_area_3d_body_entered(body: Node3D) -> void:
	if body is CharacterBody3D:
		if body.name == "Player":
			player = body
			new_dest()

func _on_area_3d_body_exited(body: Node3D) -> void:
	if body == player:
		player = null


func _on_main_menu_game_start() -> void:
	pass
