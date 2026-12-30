extends Node2D
class_name GameScene


signal switch(going_to: Master.GameScenes, with_state: int)

signal overlay(going_to: Master.GameScenes, with_state: int)


signal back(with_state: int)

signal play_music(song: Master.Music, pitch: float)



var state: = 0


@export var pause_last_scene: = true

@export var hide_last_scene: = false

func on_overlay_return(state: int = 0):
	pass
