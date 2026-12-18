class_name PlayerSelection extends Node

@export var world: GameWorld

var selected_fob_id: int = -1

func _ready():
	EventBus.select_fob.connect(_on_fob_select)
	EventBus.attack_fob.connect(_on_attack_fob)
	EventBus.deselect_fob.connect(_on_fob_deselect)

func _on_fob_select(fob_id: int) -> void:
	var fob = world.get_fob(fob_id)
	if not fob:
		return

	var selected_fob = world.get_fob(selected_fob_id)
	if selected_fob_id != -1 and selected_fob != fob:
		selected_fob.on_deselected()

	fob.on_selected()
	selected_fob_id = fob_id

func _on_fob_deselect() -> void:
	if selected_fob_id != -1:
		var fob = world.get_fob(selected_fob_id)
		if not fob:
			return

		fob.on_deselected()
		selected_fob_id = -1

func _on_attack_fob(fob_id: int) -> void:
	if selected_fob_id != -1:
		var fob = world.get_fob(fob_id)
		if not fob:
			return

		var selected_fob = world.get_fob(selected_fob_id)
		if selected_fob_id != -1 and selected_fob != fob:
			EventBus.troops_arrived.emit(fob.get_instance_id(), 100, 1)
