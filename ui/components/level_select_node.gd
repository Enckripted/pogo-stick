class_name LevelSelectNode
extends Control

@export var level_id: int
@export var level_path: String

@onready var select_button := $SceneTravelButton as SceneTravelButton
@onready var time_label := $TimeLabel as Label

#copy paste from game_ui bc i just dont care anymore
func get_time_text(secs: float) -> String:
	var suf = "%d.%d" % [(secs as int) % 60, (secs * 10 as int) % 10]
	if secs > 60:
		return "%d:%s" % [secs / 60, suf]
	return suf

func _ready() -> void:
	select_button.text = str(level_id+1)
	select_button.scene_path = level_path

	var time = BestTimes.get_time(level_id)
	var completed = time != -1

	select_button.disabled = !completed
	time_label.text = get_time_text(time) if completed else "N/A"
