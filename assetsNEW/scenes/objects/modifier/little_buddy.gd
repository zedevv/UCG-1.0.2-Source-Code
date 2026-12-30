class_name LittleBuddy
extends Node2D


const MAX_SPEED: = 1024.0
const MAX_DISTANCE: = 384.0
const ACCELERATION: = 2048.0
const PLAYER_OFFSET: = 32.0
const ORBIT_SPEED: = 96.0


@export_group("Internal References")
@export var _sprite: Sprite2D


var player: Player

var offset_angle: = randf() * TAU


func _ready() -> void :
	scale = Vector2.ZERO
	create_tween().tween_property(self, ^"scale", Vector2.ONE, 1.0)
	_sprite.texture = player.sprite.texture
	$sfxDie.stream = Master.ghost_costume.sound
	var offset_dir = Vector2.from_angle(randf() * TAU)
	global_position += offset_dir * 32.0



func _physics_process(delta: float) -> void :
	offset_angle += ORBIT_SPEED * delta
	var target: = player.global_position
	var weight: = inverse_lerp(PLAYER_OFFSET, MAX_DISTANCE, global_position.distance_to(target))
	var speed = MAX_SPEED * weight
	var velocity: = global_position.direction_to(target)
	var orbit: = velocity.orthogonal() * ORBIT_SPEED * (1.0 - weight)
	velocity *= speed
	velocity += orbit


	global_position += velocity * delta






func _on_ghost_detector_area_entered(area: Area2D) -> void :
	if area.owner is Ghost:
		if _sprite.visible:
			$sfxDie.play()
		_sprite.visible = false
		$Gravestone.visible = true
		$GhostDetector.monitoring = false
		process_mode = Node.PROCESS_MODE_DISABLED
