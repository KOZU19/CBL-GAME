extends Node2D
@onready var ui: CanvasLayer = $UI
@onready var pounding_station: Node2D = $PoundingStation
@onready var owner_scene: CharacterBody2D = $owner_scene
@onready var activity_menu: Control = $ActivityMenu
@onready var memory_card: Control = $MemoryCard
@onready var game_over_scene: Control = $GameOver
@onready var game_win_scene: Control = $GameWin


var lives :=3
var is_game_over := false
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
	get_tree().paused = false
	if current_day < max_days :
		current_day += 1
		start_day()
	else:
		finish_game()
		print("all shift completed")
func _ready() -> void:
	game_over_scene.visible = false
	
	ui.start_day_1()
	pounding_station.ui = ui
	ui.connect_owner(owner_scene)
	pounding_station.shift_finished.connect(_on_shift_finished)
	memory_card.hide()
	activity_menu.play_cards_requested.connect(_on_play_cards_requested)
	activity_menu.watch_tv_requested.connect(_on_watch_tv_requested)
	owner_scene.owner_needs_company.connect(ui.show_notif)
	owner_scene.owner_mood_changed.connect(_on_owner_mood_changed)
	ui.update_lives(lives)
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
	add_child(watch_tv_instance)
	watch_tv_instance.mood_gain_requested.connect(_on_watch_tv_mood_gain)
	watch_tv_instance.activity_finished.connect(_on_watch_tv_finished)


	
func _on_watch_tv_mood_gain(amount: float):
	print("mood gain")
	owner_scene.owner_mood = minf(owner_scene.owner_mood + amount, 100.0)
	owner_scene.owner_mood_changed.emit(owner_scene.owner_mood)
func _on_watch_tv_finished():
	print("tv finish")
	$Player.show()
	owner_scene.show()
	watch_tv_instance = null
	print("haruse wes ra eror neh")
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
func _on_shift_finished():
	
	ui.show_transition(current_day, pounding_station.production_count, pounding_station.daily_target)
	await get_tree().create_timer(3.0).timeout
	ui.hide_transition()
	get_tree().paused = true
	next_day()
func finish_game():
	print("5 days completed")
func _on_owner_mood_changed(value: float):
	if value >30.0:
		ui.hide_notif
	if value <= 0.0 and not is_game_over:
		lose_life()
func lose_life():
	lives -= 1
	ui.update_lives(lives)
	print("lives remaining: ", lives)
	if lives >0 :
		owner_scene.reset_owner_mood()
	if lives <= 0:
		is_game_over = true
		game_over()
func game_over():
	get_tree().paused = true
	game_over_scene.visible = true
	print("game over")
func game_win():
	game_win_scene.visible = true
