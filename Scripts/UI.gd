extends CanvasLayer
@onready var production_counter: Label = $ProductionCounter
@onready var shift_timer: Label = $ShiftTimer
@onready var daily_target: Label = $DailyTarget
@onready var mood_label: Label = $OwnerMood/MoodLabel
@onready var owner_scene: CharacterBody2D = $"../owner_scene"
@onready var pounding_station: Node2D = $"../PoundingStation"
@onready var day: Label = $Day
@onready var live_1: Sprite2D = $"HBoxContainer/Live-1"
@onready var live_2: Sprite2D = $"HBoxContainer/Live-2"
@onready var live_3: Sprite2D = $"HBoxContainer/Live-3"

func update_day(value:int):
	day.text = "Day"+ str(value)
func update_production(value:int):
	production_counter.text = "Production: " + str(value)
func update_daily_target(value:int, target: int):
	if value >= target:
		daily_target.text = "Daily Target: COMPLETED!"
	else:
		daily_target.text = "Daily Target: " + str(value) + " / " + str(target)
func update_shift_timer(minutes:int, seconds:int):
	shift_timer.text = "Time: %02d:%02d" % [minutes, seconds]
func update_owner_mood(value:float):
	mood_label.text = "Owner Mood: " + str(int(value))
func connect_owner(owner_scene):
	owner_scene.owner_mood_changed.connect(update_owner_mood)
	update_owner_mood(owner_scene.owner_mood)
func _process(delta: float) -> void:
	pass
