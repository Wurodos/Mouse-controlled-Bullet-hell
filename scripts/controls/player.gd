extends Node2D
class_name Player

static var instance: Player = self

@onready var shots: Node = $Shots 

@export var shot_prefab: PackedScene = null

@export var death_particle: CPUParticles2D = null

@export var damage: int = 1
@export var speed_normal: float = 0.0
@export var speed_focus: float = 0.0
@export var invincibility: float = 0.0
@export var shoot_cooldown: float = 0.0
@export var shot_speed: float = 0.0

var speed: float = 0.0
var invincibility_left: float = 0.0
var shoot_cooldown_left: float = 0.0

func _ready() -> void:
	instance = self
	SignalBus.player_hit.connect(die)

func die() -> void:
	death_particle.global_position = self.global_position
	death_particle.emitting = true
	invincibility_left = invincibility

func _process(delta: float) -> void:
	movement(delta)
	if invincibility_left > 0:
		invincibility_left -= delta
		
		if int(invincibility_left*10) % 2 == 0:
			$Sprite2D.visible = true
		else: $Sprite2D.visible = false
	
	if shoot_cooldown_left > 0:
		shoot_cooldown_left -= delta
	elif Input.is_key_pressed(KEY_Z):
		shoot()
	
	move_shots(delta)

func movement(delta: float) -> void:
	var window_size = get_viewport().get_visible_rect().size
	var current_mouse = get_viewport().get_mouse_position()
	
	var clamped_x = clamp(current_mouse.x, 0, window_size.x - 330)
	var clamped_y = clamp(current_mouse.y, 0, window_size.y)
	var clamped_pos = Vector2(clamped_x, clamped_y)
	
	var direction: Vector2 = clamped_pos - global_position
	
	var length = direction.length()
	
	if Input.is_mouse_button_pressed(MOUSE_BUTTON_RIGHT):
		speed = speed_focus
	else: speed = speed_normal
	speed *= length
	global_position += direction.normalized() * speed * delta

func shoot() -> void:
	shoot_cooldown_left = shoot_cooldown
	
	var shot: Node2D = shot_prefab.instantiate()
	$Shots.add_child(shot)
	shot.global_position = self.global_position

func move_shots(delta: float) -> void:
	for shot: Node2D in $Shots.get_children():
		shot.position.y -= shot_speed * delta
		if shot.position.y < 0: shot.queue_free()
