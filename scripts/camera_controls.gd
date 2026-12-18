class_name PlayerCamera extends Node3D

@export var pan_speed := 25.0
@export var pan_speed_multiplier := 1.75
@export var zoom_min := 20.0
@export var zoom_max := 40.0
@export var rot_speed := PI / 2
@export var map_limit := 50.0

@onready var cam: Camera3D = $Camera3D

func _ready() -> void:
	cam.position = Vector3(0, 30, 30)
	cam.look_at(Vector3.ZERO)
	cam.projection = Camera3D.PROJECTION_ORTHOGONAL
	cam.size = 40.0

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		match event.button_index:
			MOUSE_BUTTON_WHEEL_UP:
				if event.pressed: cam.size = clampf(cam.size - 4, zoom_min, zoom_max)
			MOUSE_BUTTON_WHEEL_DOWN:
				if event.pressed: cam.size = clampf(cam.size + 4, zoom_min, zoom_max)
	elif event is InputEventMagnifyGesture:
		cam.size = clampf(cam.size / event.factor, zoom_min, zoom_max)

func _process(delta: float) -> void:
	var input := Input.get_vector("left", "right", "forward", "backward")
	var dir := (transform.basis * Vector3(input.x, 0, input.y)).normalized()
	var speed := pan_speed * (pan_speed_multiplier if Input.is_action_pressed("pan_fast") else 1.0)
	global_position += dir * speed * delta * (cam.size / 40.0)

	if Input.is_action_pressed("rot_left"):  rotate_y(rot_speed * delta)
	if Input.is_action_pressed("rot_right"): rotate_y(-rot_speed * delta)

	position.x = clampf(position.x, -map_limit, map_limit)
	position.z = clampf(position.z, -map_limit, map_limit)
