extends Pattern

@export var speed: float = 0.0
@export var angle_gap: float = 0.0

func start():
	super.start()
	for angle in range(0, 360, angle_gap):
		var bullet: Bullet = BulletPool.instance.get_bullet()
		bullet.reparent(self)
		var rad = deg_to_rad(angle)
		bullet.velocity = Vector2(cos(rad)*speed, sin(rad)*speed)

func finish():
	pass
