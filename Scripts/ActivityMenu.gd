extends Control
signal play_cards_requested
signal watch_tv_requested
@onready var panel: Panel = $Panel
@onready var play_card_button: Button = $Panel/PlayCardButton
@onready var watch_tv: Button = $Panel/WatchTV

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	hide()
	play_card_button.pressed.connect(_on_play_card_pressed)
	watch_tv.pressed.connect(_on_watch_tv_pressed)
func open_menu():
	show()
func close_menu():
	hide()
func _on_play_card_pressed():
	
	close_menu()
	$"../owner_scene".owner_mood += 60.0
	play_cards_requested.emit()
func _on_watch_tv_pressed():
	$"../owner_scene".owner_mood += 5
	close_menu()
	watch_tv_requested.emit()
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_button_pressed() -> void:
	self.hide()
