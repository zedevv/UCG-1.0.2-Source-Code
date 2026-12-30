extends Node







func _init() -> void :
	print("testmod: pre-initialization")





func _enter_tree() -> void :
	print("testmod: main initialization")
	var master = get_tree().current_scene as Master
	if master:
		print("testmod: painting the town red")
		master.modulate = Color.RED




func _ready() -> void :
	print("testmod: post-initialization")
