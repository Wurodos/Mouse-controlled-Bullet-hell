extends Behavior
class_name BehRotate

@export var speed: float = 0.0

func modify_rotation(rotation: float, delta: float) -> float:
	return rotation + delta * speed
