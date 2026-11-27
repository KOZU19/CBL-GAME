extends Node2D
@onready var ui: CanvasLayer = $UI
@onready var pounding_station: Node2D = $PoundingStation
@onready var owner_scene: CharacterBody2D = $owner_scene
@onready var activity_menu: Control = $ActivityMenu
@onready var memory_card: Control = $MemoryCard

func _ready() -> void:
	memory_card.hide()
	pounding_station.ui = ui
	ui.connect_owner(owner_scene)
	activity_menu.play_cards_requested.connect(_on_play_cards_requested)
	activity_menu.watch_tv_requested.connect(_on_watch_tv_requested)
func _on_play_cards_requested():
	memory_card.reset_game()
	memory_card.show()
	print("play card")
func _on_memory_game_finished(mood_gain: float):
	owner_scene.owner_mood  = minf($owner_scene.owner_mood + mood_gain, 100.0)
	owner_scene.owner_mood_changed.emit(owner_scene.owner_mood)
	memory_card.hide()
func _on_watch_tv_requested():
	print("watch tv")
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
