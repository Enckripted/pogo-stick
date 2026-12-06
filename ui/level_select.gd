extends CanvasLayer

const LEVEL_DIR = "res://levels"

@export var level_select_node: PackedScene

@onready var levels_container = $Levels

func populate_levels() -> int:
	var dir = DirAccess.open(LEVEL_DIR)
	var i = 0
	for file_path: String in dir.get_files():
		var path = LEVEL_DIR+"/"+file_path
		var node = level_select_node.instantiate() as LevelSelectNode
		node.level_path = path
		node.level_id = i
		levels_container.add_child(node)
		i += 1
		
	return len(dir.get_files())

func _ready() -> void:
	populate_levels()
