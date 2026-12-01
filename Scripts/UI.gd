extends CanvasLayer
@onready var production_counter: Label = $ProductionCounter
@onready var shift_timer: Label = $ShiftTimer
@onready var daily_target: Label = $DailyTarget
@onready var mood_label: Label = $OwnerMood/MoodLabel
@onready var owner_scene: CharacterBody2D = $"../owner_scene"
@onready var pounding_station: Node2D = $"../PoundingStation"
@onready var day: Label = $Day
@onready var live_icons = [$"Lives/Live-1", $"Lives/Live-2", $"Lives/Live-3"]
@onready var owner_notif: Control = $OwnerNotif
@onready var timer: Timer = $Timer

func _ready():
	owner_notif.hide()
	timer.timeout.connect(_on_notice_timeout)
func show_notif():
	owner_notif.show()
	timer.start()
	
func hide_notif():
	owner_notif.hide()
	timer.stop()
func update_day(value:int):
	day.text = str(value)
func update_production(value:int):
	production_counter.text = "Production: " + str(value)
func update_daily_target(value:int, target: int):
	if value >= target:
		daily_target.text = "Daily Target: COMPLETED!"
	else:
		daily_target.text = "Daily Target: " + str(value) + " / " + str(target)
#func update_shift_timer(val):
	#$TimeBar.value = val
func update_owner_mood(values:float):
	$MoodPanel/MoodBar.value = int(values)
	#mood_label.text = "Owner Mood: " + str(int(value))
func connect_owner(owner_scene):
	owner_scene.owner_mood_changed.connect(update_owner_mood)
	update_owner_mood(owner_scene.owner_mood)
func _process(delta: float) -> void:
	pass
func update_lives(value:int):
	for i in range(live_icons.size()):
		live_icons[i].visible = i < value
func _on_notice_timeout():
	owner_notif.hide()  
func start_day_1():
	$Transition.show()
	$Transition/ProductionResult.hide()
	$Transition/StatusResult.hide()
	
	$Transition/Label.text= "Day 1 Starts!"
	await  get_tree().create_timer(1.5).timeout
	$Transition.hide()
func show_transition(day_update: int, prod: int, target: int):
	$Transition.show()
	$Transition/ProductionResult.show()
	$Transition/StatusResult.show()
	
	$Transition/Label.text= "Day " + str(day_update)  + " Ends"
	$Transition/ProductionResult.text= "Production: " +str(prod) + " /" + str(target)
	if prod >= target:
		$Transition/StatusResult.text = "Target Reached!"
	else:
		$Transition/StatusResult.text = "Target Not Reached!"
		
	
	await  get_tree().create_timer(1.5).timeout
	$Transition/Label.text= "Day " + str(day_update + 1) +" Starts!"
	$Transition/ProductionResult.hide()
	$Transition/StatusResult.hide()
func hide_transition():
	$Transition.hide()
