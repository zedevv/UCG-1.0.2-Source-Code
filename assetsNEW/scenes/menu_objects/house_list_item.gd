extends HBoxContainer
class_name HouseListItem


enum Status{
	COMPLETE = 0, 
	SHOWN = 1, 
	HIDDEN = 2, 
}



@export var unlock: StringName = &""


@export var prerequisite: StringName = &""

@export var obscured: = false

@export var description_template: String = ""


@export var hint_template: String = ""

@export var template_parameter: String = ""

@export var hint_parameter: String = ""

@export_group("Internal References")
@export var _unlock_label: Label
@export var _description_label: Label
@export var _status_icon: Sprite2D


func _ready() -> void :
	if unlock.is_empty():
		queue_free()
		return

	_status_icon.frame = Status.SHOWN
	_unlock_label.text = tr(&"UNLOCK_" + unlock)
	_description_label.text = "%s %s" % [
		tr(&"UNLOCK_LIST_Prefix"), 
		tr(description_template).format({"param": template_parameter})
	]

	if Master.save_data.unlocks[unlock]:
		_status_icon.frame = Status.COMPLETE
		return

	if obscured:
		_unlock_label.text = "???"

	if not prerequisite.is_empty():
		if not Master.save_data.unlocks[prerequisite]:
			_status_icon.frame = Status.HIDDEN
			_unlock_label.text = "???"
			_description_label.text = "%s %s" % [tr(&"UNLOCK_LIST_Prefix"), "???"]
			return

	if not hint_template.is_empty():
		_description_label.text = "%s %s" % [
			tr(&"UNLOCK_LIST_Prefix"), 
			tr(hint_template).format({"param": hint_parameter})
		]
