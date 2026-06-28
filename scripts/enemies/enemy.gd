extends Node2D
class_name Enemy

@export var health: int = 0
@export var behaviors: Array[Behavior] = []
@export var collision_dist: float = 0

func take_hit(damage: int) -> void:
	health -= damage
	if health <= 0: die()

func die() -> void:
	queue_free()
