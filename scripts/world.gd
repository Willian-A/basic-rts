class_name World extends Node3D

var fobs: Dictionary = {}

func _enter_tree() -> void:
	EventBus.subscribe_fob.connect(_add_fob)
	EventBus.troops_arrived.connect(_troops_arrived)

func _ready() -> void:
	EventBus.troops_arrived.emit(fobs.keys()[0], 100, 1)

func _troops_arrived(target_id: int, qty: int, owner_id: int) -> void:
	if fobs.has(target_id):
		fobs[target_id].on_troops_arrived(qty, owner_id)

func _add_fob(fob: Fob) -> void:
	fobs[fob.get_instance_id()] = fob
