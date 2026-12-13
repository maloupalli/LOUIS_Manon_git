extends CharacterBody2D
class_name Violet

var direction : Vector2
@export var character_speed: float = 80.0
@onready var violet = $PlayerSprite

func _physics_process(_delta: float) -> void:
	direction = Input.get_vector("left", "right", "up", "down")
	velocity = direction * character_speed
	update_animation()
	move_and_slide()

## animated sprite made with a tutorial nammed in the assets credits txt

func update_animation():
	if direction == Vector2(0, 0):
		violet.play("idle")
	if direction == Vector2(1, 0):
		violet.play("walk_right")
	if direction == Vector2(-1, 0):
		violet.play("walk_left")
	if direction == Vector2(0, 1):
		violet.play("walk_down")
	if direction == Vector2(0, -1):
		violet.play("walk_up")
