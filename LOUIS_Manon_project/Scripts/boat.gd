extends Area2D

signal player_hit
var direction : Vector2 = Vector2.LEFT
@export var boat_speed : float = 150.0
var colours : Array = [preload("res://Assets/Objects/YellowBoat.png"), preload("res://Assets/Objects/RedBoat.png")]

func _ready() -> void:
	if position.x < 0:
		direction = Vector2.RIGHT
		$BoatSprite.flip_h = true
	$BoatSprite.texture = colours.pick_random()

func _process(delta: float) -> void:
	position += direction * boat_speed * delta


func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	queue_free()


func _on_body_entered(body: Node2D) -> void:
	if body is CharacterBody2D:
		player_hit.emit()
