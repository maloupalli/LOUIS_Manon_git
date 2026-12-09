extends CharacterBody2D

var direction : Vector2
var speed: int = 70

func _physics_process(_delta: float) -> void:
	direction = Input.get_vector("left", "right", "up", "down")
	velocity = direction * speed
	move_and_slide()
