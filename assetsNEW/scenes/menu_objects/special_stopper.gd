extends Area2D
class_name SpecialStopper

@export var thought: String

func _on_body_entered(body: Node2D) -> void :
	if body is Player:
		body.velocity = Vector2.ZERO
		if !thought.is_empty():
			Master.thought_displayer.play_thought(thought)
			Master.thought_displayer.autoplay_fallback = true
			Master.thought_displayer.fallback_category = thought
