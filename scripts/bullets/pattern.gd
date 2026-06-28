@abstract
extends Node2D
class_name Pattern

@export var delay: float = 0.0
@export var behaviors: Array[Behavior] = []

func _ready() -> void:
	visible = false

func start():
	visible = true
	
@abstract func finish()
