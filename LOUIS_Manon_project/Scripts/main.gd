extends Node2D

## To instanciate the boat scene in main
const boat_scene : PackedScene = preload("res://Scenes/boat.tscn")

## Array of position for the spawning boats
var boat_spawn_positions : Array[Vector2] = [
	Vector2(610, 120), Vector2(610, 215), Vector2(610, 468), Vector2(610, 563), 
	Vector2(-1, 170), Vector2(-1, 264), Vector2(-1, 307), Vector2(-1, 515)
]

## enum for game states
enum GameState {PLAYING, WON, GAMEOVER}
const game_over_scene : PackedScene = preload("res://Scenes/game_over_screen.tscn")
const win_scene : PackedScene = preload("res://Scenes/you_win_screen.tscn")
var current_game_state : GameState = GameState.PLAYING
var current_game_screen: Control = null
@onready var hud_layer: CanvasLayer = $HUDLayers

func _ready() -> void:
	###test###
	#set_game_state(GameState.GAMEOVER)
	#set_game_state(GameState.WON)
	set_game_state(GameState.PLAYING)

func set_game_state(new_state: GameState) -> void:
	current_game_state = new_state
	match current_game_state:
		GameState.PLAYING:
			pass
		GameState.GAMEOVER:
			current_game_screen = game_over_scene.instantiate()
			hud_layer.add_child(current_game_screen)
		GameState.WON: 
			current_game_screen = win_scene.instantiate()
			hud_layer.add_child(current_game_screen)
			

func _on_boat_timer_timeout() -> void:
	var starting_position : Vector2 = boat_spawn_positions.pick_random()
	var new_boat = boat_scene.instantiate()
	new_boat.position = starting_position
	new_boat.player_hit.connect(_on_boat_player_hit)
	add_child(new_boat)


func _on_finish_area_body_entered(_body: Node2D) -> void:
	set_game_state(GameState.WON)
	print("YOU DID IT!")
	
func _on_boat_player_hit() -> void:
	set_game_state(GameState.GAMEOVER)	
	
	
	
