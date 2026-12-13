extends Area2D

signal pickedup

func _on_body_entered(body: Node2D) -> void:
	if body is Violet:
		pickedup.emit()
		queue_free()
