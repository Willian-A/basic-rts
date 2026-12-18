class_name Fob extends StaticBody3D

func _ready() -> void:
	add_to_group("fob")
	EventBus.subscribe_fob.emit(self)

func on_troops_arrived(qty: int, owner_id: int) -> void:
	print(self.name," troops arrived: ", qty, " owner: ", owner_id)

func on_selected() -> void:
	print("Fob selected: ", self.name)

func on_deselected() -> void:
	print("Fob deselected: ", self.name)
