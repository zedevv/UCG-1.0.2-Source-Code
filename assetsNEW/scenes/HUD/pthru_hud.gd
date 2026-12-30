extends CanvasLayer
class_name PthruHUD

@onready var tscore_text: = $TotalScore as RichTextLabel
@onready var tprism_text: = $TotalPrisms as Label

@onready var resets_text = $Resets as Label
@onready var ttime_text = $TotalTime as Label

@onready var test_mode_text: RichTextLabel = $TestMode

func _ready() -> void :
	test_mode_text.visible = PThru.test_mode
