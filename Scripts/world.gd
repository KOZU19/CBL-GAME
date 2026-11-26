extends Node2D
@onready var ui: CanvasLayer = $UI
@onready var pounding_station: Node2D = $PoundingStation
@onready var owner_scene: CharacterBody2D = $owner_scene
@onready var activity_menu: Control = $ActivityMenu





func _ready() -> void:
	pounding_station.ui = ui
	ui.connect_owner(owner_scene)
	activity_menu.play_cards_requested.connect(_on_play_cards_requested)
	activity_menu.watch_tv_requested.connect(_on_watch_tv_requested)
	
func _on_play_cards_requested():
	print("play card")
func _on_watch_tv_requested():
	print("watch tv")
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
