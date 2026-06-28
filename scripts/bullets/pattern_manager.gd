extends Node2D

var player: Player = null

func _ready() -> void:
	player = Player.instance
	for pattern: Pattern in get_children():
		get_tree().create_timer(pattern.delay).timeout.connect(pattern.start)

func _process(delta: float) -> void:
	for pattern: Pattern in get_children():
		if pattern.visible: update_pattern(pattern, delta)
	check_collisions()
	cull_offscreen()

func update_pattern(pattern: Pattern, delta: float) -> void:
	for behavior: Behavior in pattern.behaviors:
		pattern.position = behavior.modify_position(pattern.position, delta)
		pattern.rotation = behavior.modify_rotation(pattern.rotation, delta)
		pattern.scale = behavior.modify_scale(pattern.scale, delta)
	for bullet: Bullet in pattern.get_children():
		bullet.distance += bullet.velocity*delta 
		bullet.position = bullet.distance

func check_collisions() -> void:
	
	for bullet: Bullet in BulletPool.instance.bullets:
		if Player.instance.invincibility_left > 0: return
		if not bullet.visible: continue
		if bullet.global_position.distance_to(player.global_position) < bullet.collision_distance:
			SignalBus.player_hit.emit()

func cull_offscreen() -> void:
	for pattern: Pattern in get_children():
		if not pattern.visible: continue
		
		for bullet: Bullet in pattern.get_children():
			if is_node_offscreen(bullet):
				BulletPool.instance.return_bullet(bullet)

func is_node_offscreen(node: Node2D) -> bool:
	return node.global_position.y < -50 || node.global_position.x < -50 || node.global_position.x > 900 || node.global_position.y > 700
