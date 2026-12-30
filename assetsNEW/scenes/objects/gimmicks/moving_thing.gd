extends Node2D


@export var autoscroll: = Vector2.ZERO


func _process(delta: float) -> void :
	position += autoscroll * delta
