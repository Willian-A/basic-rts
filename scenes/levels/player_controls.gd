class_name PlayerControls extends Camera3D

const RAY_LENGTH = 1000

func _unhandled_input(event: InputEvent) -> void:
	if Input.is_action_just_pressed("left_click"):
		var result = _shoot_raycast()

		if result != null and result.is_in_group("fob"):
			EventBus.select_fob.emit(result.get_instance_id())
			return

		EventBus.deselect_fob.emit()

	if Input.is_action_just_pressed("right_click"):
		var result = _shoot_raycast()

		if result != null and result.is_in_group("fob"):
			EventBus.attack_fob.emit(result.get_instance_id())


func _shoot_raycast() -> Object:
	var space_state = get_world_3d().direct_space_state
	var mousepos = get_viewport().get_mouse_position()

	var origin = self.project_ray_origin(mousepos)
	var end = origin + self.project_ray_normal(mousepos) * RAY_LENGTH
	var query = PhysicsRayQueryParameters3D.create(origin, end)
	query.collide_with_areas = true

	var result = space_state.intersect_ray(query)

	return result.collider
