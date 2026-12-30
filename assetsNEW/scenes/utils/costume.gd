extends Resource
class_name Costume



@export var name: String

@export var graphic: Texture2D

@export var material: Material

@export var sound: AudioStream = preload("res://assetsNEW/sounds/ghost/cannyJumpscare.ogg")

@export var custom_scene: PackedScene

@export var ghost_costume: StringName = &"uncanny"
