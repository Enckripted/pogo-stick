extends Node

const BEST_TIMES_FILEPATH = "user://besttimes.save"

var _best_times: Array[float] = []

func save_to_file():
	var save_file = FileAccess.open(BEST_TIMES_FILEPATH, FileAccess.WRITE)
	var json = JSON.stringify(_best_times)
	print(json)
	save_file.store_string(json)

func load_from_file():
	if not FileAccess.file_exists(BEST_TIMES_FILEPATH):
		return

	var save_file = FileAccess.open(BEST_TIMES_FILEPATH, FileAccess.READ)
	var json = JSON.parse_string(save_file.get_line()) as Array[float]
	_best_times.assign(json)
	print(_best_times)
	
func get_time(level_id: int):
	if level_id >= len(_best_times):
		return -1
	return _best_times[level_id]

func post_time(level_id: int, time: float):
	while level_id >= len(_best_times):
		_best_times.append(-1)
	
	if _best_times[level_id] == -1 or time < _best_times[level_id]:
		_best_times[level_id] = time

	print("posted time of %d for level id %d" % [time, level_id])
	save_to_file()

func _ready() -> void:
	load_from_file()
