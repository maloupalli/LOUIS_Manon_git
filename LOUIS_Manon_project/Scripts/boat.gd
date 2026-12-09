extends Area2D

signal player_hit
var direction : Vector2 = Vector2.LEFT
var speed : int = 110


func _ready() -> void:
	if position.x < 0:
		direction = Vector2.RIGHT
		$BoatSprite.flip_h = true


func _process(delta: float) -> void:
	position += direction * speed * delta


func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	queue_free()


func _on_body_entered(body: Node2D) -> void:
	if body is CharacterBody2D:
		player_hit.emit()
