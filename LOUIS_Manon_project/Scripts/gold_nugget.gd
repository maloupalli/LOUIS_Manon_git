extends Area2D

signal pickedup

func _on_body_entered(body: Node2D) -> void:
	if body is CharacterBody2D:
		pickedup.emit()
		queue_free()
