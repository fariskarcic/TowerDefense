extends Camera3D

@export var grid_map: GridMap 
@export var turret_manager: Node3D
@export var turret_cost := 100

@onready var ray_cast_3d: RayCast3D = $RayCast3D
@export var clickable_range: float = 100
@onready var bank = get_tree().get_first_node_in_group("bank")

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var mouse_position: Vector2 = get_viewport().get_mouse_position()
	ray_cast_3d.target_position = project_local_ray_normal(mouse_position) * clickable_range
	ray_cast_3d.force_raycast_update()
	
	if ray_cast_3d.is_colliding():
		if bank.gold >= turret_cost:
			Input.set_default_cursor_shape(Input.CURSOR_POINTING_HAND)
			var collider = ray_cast_3d.get_collider()
			if collider is GridMap:
				if Input.is_action_pressed("click"):
					var collision_point = ray_cast_3d.get_collision_point()
					var cell = grid_map.local_to_map(collision_point)
					# For bug where if you manage to accidentally press on the side on gridmap tiles it wont update the cell below
					if grid_map.get_cell_item(cell) == 0: 
						grid_map.set_cell_item(cell, 1)
						turret_manager.build_turret(grid_map.map_to_local(cell))
						bank.gold -= turret_cost
		else:
			Input.set_default_cursor_shape(Input.CURSOR_ARROW)
	else:
		Input.set_default_cursor_shape(Input.CURSOR_ARROW)
	
