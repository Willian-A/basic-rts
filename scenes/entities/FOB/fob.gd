class_name Fob extends CSGBox3D

func _ready() -> void:
	EventBus.subscribe_fob.emit(self)

func on_troops_arrived(qty: int, owner_id: int) -> void:
	print("Fob troops arrived: ", qty, " owner: ", owner_id)
