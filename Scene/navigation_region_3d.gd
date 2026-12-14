extends NavigationRegion3D


func _ready() -> void:
	bake_navigation_mesh(true)

func _physics_process(delta: float) -> void:
	if not is_baking():
		bake_navigation_mesh(true)
