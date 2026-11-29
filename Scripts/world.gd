extends Node2D
@onready var ui: CanvasLayer = $UI
@onready var pounding_station: Node2D = $PoundingStation
@onready var owner_scene: CharacterBody2D = $owner_scene
@onready var activity_menu: Control = $ActivityMenu
@onready var memory_card: Control = $MemoryCard

var current_day := 1
var max_days := 5
const WATCH_TV_SCENE= preload("res://Scenes/WatchTV.tscn")
var watch_tv_instance: CanvasLayer
func start_day():
	ui.update_day(current_day)
	#pounding_station.reset_daily_stock()
	#pounding_station.update_stock_ui()
	pounding_station.set_daily_target(current_day)
	pounding_station.reset_daily_shift()
	pounding_station.reset_daily_production()
	print("starting day ", current_day)
func next_day():
	if current_day < max_days :
		current_day += 1
		start_day()
	else:
		finish_game()
		print("all shift completed")
func _ready() -> void:
	pounding_station.ui = ui
	ui.connect_owner(owner_scene)
	pounding_station.shift_finished.connect(_on_shift_finished)
	memory_card.hide()
	activity_menu.play_cards_requested.connect(_on_play_cards_requested)
	activity_menu.watch_tv_requested.connect(_on_watch_tv_requested)
	start_day()
func _on_play_cards_requested():
	memory_card.reset_game()
	memory_card.show()
	print("play card")
func _on_memory_game_finished(mood_gain: float):
	owner_scene.owner_mood  = minf($owner_scene.owner_mood + mood_gain, 100.0)
	owner_scene.owner_mood_changed.emit(owner_scene.owner_mood)
	memory_card.hide()
func _on_watch_tv_requested():
	if is_instance_valid(watch_tv_instance):
		return
	watch_tv_instance = WATCH_TV_SCENE.instantiate()
	watch_tv_instance.process_mode = Node.PROCESS_MODE_ALWAYS
	watch_tv_instance.mood_gain_requested.connect(_on_watch_tv_mood_gain)
	watch_tv_instance.activity_finished.connect(_on_watch_tv_finished)
	add_child(watch_tv_instance)
	get_tree().paused = true
	
func _on_watch_tv_mood_gain(amount: float):
	owner_scene.owner_mood = minf(owner_scene.owner_mood + amount, 100.0)
	owner_scene.owner_mood_changed.emit(owner_scene.owner_mood)
func _on_watch_tv_finished():
	get_tree().paused = false
	watch_tv_instance = null
	print("haruse wes ra eror neh")
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
func _on_shift_finished():
	next_day()
func finish_game():
	print("5 days completed")
