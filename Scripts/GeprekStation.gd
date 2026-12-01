extends Node2D
var ui
@onready var pestle: Area2D = $Pestle
@onready var owner_scene: CharacterBody2D = $"../owner_scene"
signal shift_finished
var production_count := 0
var shift_time:= 50.0
var shift_running := false
var daily_target := 10
var daily_targets:= [5, 8, 12, 15, 18]
var chicken_stock:= 10
var max_shift_time:= 50.0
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
	if production_count >= daily_target:
		shift_finished.emit()
		
func _on_button_pressed() -> void:
	self.visible = false
	$"../Player".visible = true
	$"../owner_scene".visible = true
func update_timer(delta):
	if not shift_running:
		return
	shift_time -= delta
	shift_time =maxf(shift_time, 0.0)
	#var minutes = int(shift_time) / 60
	#var seconds = int(shift_time) %60
	var progress= 1.0 - (shift_time / max_shift_time)
	ui.update_shift_timer(progress *100.0)
	if shift_time <= 0.0:
		shift_running = false
		shift_finished.emit()
		print("shift done")
		
func reset_daily_production():
	production_count=0
func set_daily_target(day:int):
	daily_target = daily_targets[day-1]
	ui.update_daily_target(production_count, daily_target)
func reset_daily_shift():
	shift_time = 50.0
	shift_running = true
func start_shift():
	shift_running = true
