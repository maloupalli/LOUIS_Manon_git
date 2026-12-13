extends CharacterBody2D
class_name Violet

var direction : Vector2
@export var character_speed: float = 80.0

func _physics_process(_delta: float) -> void:
	direction = Input.get_vector("left", "right", "up", "down")
	velocity = direction * character_speed
	move_and_slide()
