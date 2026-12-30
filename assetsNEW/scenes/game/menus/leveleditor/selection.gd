extends ReferenceRect
@onready var editor: levelEditor = $".."

func _process(delta: float) -> void :
	if editor.selectedThing != null:
		$name.text = editor.selectedThing.name
