extends Control

@onready var died_ui := $DiedUi as Control
@onready var won_ui := $LevelComplete as Control
@onready var stopwatch_label := $StopwatchLabel as Label
@onready var final_time_label := $LevelComplete/LabelTime as Label

@onready var player := get_tree().current_scene.get_node("Player") as Player
@onready var stopwatch := get_tree().current_scene.get_node("Stopwatch") as Stopwatch

func get_time_text(secs: float) -> String:
	var suf = "%d.%d" % [(secs as int) % 60, (secs * 10 as int) % 10]
	if secs > 60:
		return "%d:%s" % [secs / 60, suf]
	return suf

func _process(_delta: float) -> void:
	stopwatch_label.text = get_time_text(stopwatch.elapsed)
	final_time_label.text = "Time: %s" % get_time_text(stopwatch.elapsed)

	assert(not (player.won and player.dead))
	won_ui.visible = player.won
	stopwatch_label.visible = not player.won
	died_ui.visible = player.dead

	if (player.dead or player.won) and Input.is_action_just_pressed("ui_cancel"):
		get_tree().change_scene_to_file(Globals.MAIN_MENU_PATH)
