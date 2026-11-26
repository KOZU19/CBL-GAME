extends Node2D
var ui
@onready var pestle: Area2D = $Pestle
@onready var owner_scene: CharacterBody2D = $"../owner_scene"

var production_count := 0
var shift_time:= 300.0
var shift_running := true
var daily_target:= 10


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pestle.chicken_finished.connect(_on_chicken_finished)
func _on_chicken_finished():
	production_count+= 1
	ui.update_production(production_count)
	ui.update_daily_target(production_count, daily_target)
	print("total_finished: ", production_count)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	update_timer(delta)
func _on_button_pressed() -> void:
	self.visible = false
	$"../Player".visible = true
	$"../owner_scene".visible = true
func update_timer(delta):
	if not shift_running:
		return
	shift_time -= delta
	shift_time =max(shift_time, 0.0)
	var minutes = int(shift_time) / 60
	var seconds = int(shift_time) %60
	ui.update_shift_timer(minutes, seconds)
	if shift_time <= 0.0:
		shift_running = false
		print("shift done")
