class_name Level
extends Node2D

signal player_die
signal player_win

@export var level_id: int
#if it wasn't the end of the project i would care about making this go to next up in level_id
@export var next_scene: PackedScene

@onready var stopwatch := $Stopwatch as Stopwatch

var player_died := false
var player_won := false

func go_to_main_menu():
	get_tree().change_scene_to_file(Globals.MAIN_MENU_PATH)

func reload_level():
	get_tree().reload_current_scene()

func next_level():
	get_tree().change_scene_to_packed(next_scene)

func _on_player_die():
	assert(!player_won)
	player_died = true

	stopwatch.stop()

func _on_player_win():
	assert(!player_died)
	player_won = true

	stopwatch.stop()
	BestTimes.post_time(level_id, stopwatch.elapsed)

func _ready() -> void:
	player_die.connect(_on_player_die)
	player_win.connect(_on_player_win)

func _process(_delta: float) -> void:
	if (player_died or player_won) and Input.is_action_just_pressed("ui_cancel"): #Esc
		go_to_main_menu()
	
	if player_won and Input.is_action_just_pressed("retry_level"): #R
		reload_level()
			
	if player_died and Input.is_action_just_pressed("ui_accept"): #Space
		reload_level()

	if player_won and Input.is_action_just_pressed("ui_accept"): #Space
		next_level()
