extends Button
class_name LevelSelectButton

@export var level_num: Label
@export var prisms: Node2D
@export var locked: Node2D
@export var peak_sparkles: CPUParticles2D
@export var peaked_modulate: Color

var ID: String



















func _init() -> void :
	pressed.connect(_on_pressed)

func set_lock(value: bool):
	disabled = value
	locked.visible = value
	level_num.visible = not value
	prisms.visible = not value

func mark_peaked() -> void :
	self_modulate = peaked_modulate
	create_tween().tween_property(peak_sparkles, ^"emitting", true, randf() * peak_sparkles.lifetime)


func _on_pressed() -> void :
	Master.play_select_sound()
