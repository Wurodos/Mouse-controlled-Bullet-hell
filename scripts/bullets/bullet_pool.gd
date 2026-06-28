extends Node
class_name BulletPool

static var instance: BulletPool = self

@export var bullet_base: PackedScene = null
@export var max_bullets: int = 0

var used: int = 0
var bullets: Array[Bullet]

func _enter_tree() -> void:
	instance = self
	for i in range(max_bullets):
		add_child(bullet_base.instantiate())
	bullets.append_array(get_children())

func get_bullet() -> Bullet:
	var bullet: Bullet = bullets[used]
	used += 1
	bullet.visible = true
	return bullet

func return_bullet(bullet: Bullet) -> void:
	bullet.reparent(self)
	bullet.visible = false
	used -= 1
