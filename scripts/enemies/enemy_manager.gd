extends Node
class_name EnemyManager

func _process(delta: float) -> void:
	for enemy: Enemy in get_children():
		update_enemy(enemy, delta)
		check_collisions(enemy)

func update_enemy(enemy: Enemy, delta: float) -> void:
	for behavior: Behavior in enemy.behaviors:
		enemy.position = behavior.modify_position(enemy.position, delta)
		enemy.rotation = behavior.modify_rotation(enemy.rotation, delta)
		enemy.scale = behavior.modify_scale(enemy.scale, delta)

func check_collisions(enemy: Enemy) -> void:
	for shot: Node2D in Player.instance.shots.get_children():
		if shot.visible and shot.global_position.distance_to(enemy.global_position) < enemy.collision_dist:
			shot.visible = false
			enemy.take_hit(Player.instance.damage)
		
