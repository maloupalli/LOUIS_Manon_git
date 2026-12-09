extends Node2D

## To instanciate the boat scene in main
const boat_scene : PackedScene = preload("res://Scenes/boat.tscn")

## Array of position for the spawning boats
var boat_spawn_positions : Array[Vector2] = [
	Vector2(610, 120), Vector2(610, 215), Vector2(610, 468), Vector2(610, 563), 
	Vector2(-1, 170), Vector2(-1, 264), Vector2(-1, 307), Vector2(-1, 515)
]


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_boat_timer_timeout() -> void:
	var starting_position : Vector2 = boat_spawn_positions.pick_random()
	var new_boat = boat_scene.instantiate()
	new_boat.position = starting_position
	add_child(new_boat)
