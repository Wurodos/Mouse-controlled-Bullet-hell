extends Node

@export var health: int = 0

func _ready() -> void:
	SignalBus.player_hit.connect(_on_player_hit)

func _on_player_hit() -> void:
	health -= 1
	
	if health >= 0: $Container.get_child(health).visible = false
	if health == 0: get_tree().quit()
