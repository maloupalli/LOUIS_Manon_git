extends Node2D

var game_timer: int = 0
var gold_count: int = 0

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

## Array of positions for the spawning gold // tried to replace it like I did with the boat spawner but couldn't find a way to make it work
var gold_spawn_positions : Array[Vector2] = [
	Vector2(130, 9), Vector2(198, 29), Vector2(33, 49), Vector2(529, 52), Vector2(250, 145),
	Vector2(42, 189), Vector2(522, 213), Vector2(48, 306), Vector2(53, 371), Vector2(427, 353), 
	Vector2(219, 406), Vector2(568, 402), Vector2(64, 467), Vector2(127, 538), Vector2(554, 565),
	Vector2(268, 600), Vector2(136, 615), Vector2(24, 665), Vector2(468, 681), Vector2(361, 252),
	Vector2(345, 497), Vector2(564, 284), Vector2(401, 43), Vector2(295, 281)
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
	for i in range(10):
		var pos = gold_spawn_positions.pick_random()
		var nugget = gold_nugget.instantiate()
		nugget.pickedup.connect(_on_nugget_collected)
		nugget.position = pos
		add_child(nugget)
		gold_spawn_positions.erase(pos)	

func _on_nugget_collected():
	gold_count += 100
	$HUDLayers/GoldCount.text = str(gold_count)
		
func _on_game_timer_timeout() -> void:
	game_timer += 1
	$HUDLayers/TimeCount.text = str(game_timer)
