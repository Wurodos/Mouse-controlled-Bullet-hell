extends Behavior
class_name BehMoveDirection

@export var velocity: Vector2

func modify_position(pos: Vector2, delta: float) -> Vector2:
	return pos + velocity * delta
