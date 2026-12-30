extends Button
class_name PauseButton


@export var GO_TO: Master.GameScenes
@export var with_state: int = 0

@export var does_overlay: = false


@export var does_back: = false

func write():
	Master.save_data.write_save()
