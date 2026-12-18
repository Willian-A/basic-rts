extends Node

signal subscribe_fob(fob: Fob)

signal troops_sent(target_id: int, qty: int, owner_id: int)
signal troops_arrived(target_id: int, qty: int, owner_id: int)

signal captured_fob(fob_id: int)

signal select_fob(fob_id: int)
signal attack_fob(fob_id: int)
signal deselect_fob()
