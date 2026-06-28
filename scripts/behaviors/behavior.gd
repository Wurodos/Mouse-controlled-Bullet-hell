@abstract
extends Resource
class_name Behavior

func modify_position(pos: Vector2, _delta: float) -> Vector2: return pos
func modify_rotation(rotation: float, _delta: float) -> float: return rotation
func modify_scale(scale: Vector2, _delta: float) -> Vector2: return scale
