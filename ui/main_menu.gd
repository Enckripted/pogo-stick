extends CanvasLayer

@onready var quit_button = $QuitButton as Button

func _ready() -> void:
	quit_button.pressed.connect(get_tree().quit)