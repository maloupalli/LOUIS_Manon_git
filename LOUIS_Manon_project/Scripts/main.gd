extends Node2D

## To instanciate the boat scene in main
const boat_scene : PackedScene = preload("res://Scenes/boat.tscn")

## Array of positions for the spawning boats // changed method on Elise's suggestion
#var boat_spawn_positions : Array[Vector2] = [
	#Vector2(610, 120), Vector2(610, 215), Vector2(610, 468), Vector2(610, 563), 
	#Vector2(-1, 170), Vector2(-1, 264), Vector2(-1, 307), Vector2(-1, 515)
#]

## enum for game states
enum GameState {PLAYING, WON, GAMEOVER}
const game_over_scene : PackedScene = preload("res://Scenes/game_over_screen.tscn")
const win_scene : PackedScene = preload("res://Scenes/you_win_screen.tscn")
var current_game_state : GameState = GameState.PLAYING
var current_game_screen: Control = null
@onready var hud_layer: CanvasLayer = $HUDLayers

## Array of positions for the spawning gold 
var gold_spawn_positions : Array[Vector2] = [
	Vector2(502, 20), Vector2(37, 20), Vector2(253, 151), Vector2(78, 188), Vector2(452, 233),
	Vector2(310, 255), Vector2(320, 263), Vector2(34, 348), Vector2(483, 385), Vector2(219, 400), 
	Vector2(30, 487), Vector2(455, 532), Vector2(127, 563), Vector2(570, 604), Vector2(27, 663)
]

## To instanciate gold nuggets
const gold_nugget : PackedScene = preload("res://Scenes/gold_nugget.tscn")

func _ready() -> void:
	###test###
	#set_game_state(GameState.GAMEOVER)
	#set_game_state(GameState.WON)
	set_game_state(GameState.PLAYING)
	spawn_gold()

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
	var starting_position = $BoatSpawners.get_children().pick_random()
	var new_boat = boat_scene.instantiate()
	new_boat.global_position = starting_position.global_position
	new_boat.player_hit.connect(_on_boat_player_hit)
	add_child(new_boat)


func _on_finish_area_body_entered(_body: Node2D) -> void:
	set_game_state(GameState.WON)
	print("YOU DID IT!")
	
func _on_boat_player_hit() -> void:
	set_game_state(GameState.GAMEOVER)	
	
func spawn_gold() -> void:
	for i in range(5):
		var pos = gold_spawn_positions.pick_random()
		var nugget = gold_nugget.instantiate()
		nugget.position = pos
		add_child(nugget)
		gold_spawn_positions.erase(pos)	
	
