class_name Stopwatch
extends Node

@export var start_on_ready := true

var elapsed := 0.0
var running := false

func reset():
	elapsed = 0.0

func start():
	running = true

func stop():
	running = false

func _ready() -> void:
	if start_on_ready:
		start()

func _process(delta: float) -> void:
	if running:
		elapsed += delta
