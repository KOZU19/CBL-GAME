extends Control
signal game_finished(mood_gain: float)
@onready var status: Label = $CenterContainer/VBoxContainer/Status
@onready var grid_container: GridContainer = $CenterContainer/VBoxContainer/GridContainer
var card_back= preload("res://Assets/Card-placeholder/back.png")
var card_faces=[
	preload("res://Assets/Card-placeholder/card-1.png"),
	preload("res://Assets/Card-placeholder/card-2.png"),
	preload("res://Assets/Card-placeholder/card-3.png")
]
var card_values:  Array=[]
var card_buttons:Array[TextureButton] = []
var revealed: Array[bool] = []
var selected_cards : Array[int] = []
var matched_pairs := 0
var game_over := false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	card_values = [0,0, 1, 1, 2, 2]
	card_values.shuffle()
	revealed.resize(card_values.size())

	for i in range(card_values.size()):
		revealed[i] = false
		var button = TextureButton.new()
		button.texture_normal = card_back
		button.texture_pressed = card_back
		button.ignore_texture_size = true
		button.custom_minimum_size = Vector2(110,140)
		button.stretch_mode = TextureButton.STRETCH_KEEP_ASPECT_CENTERED
		button.pressed.connect(_on_card_pressed.bind(i))
		grid_container.add_child(button)
		card_buttons.append(button)
func  _on_card_pressed(index: int):
	if game_over:
		return
	if selected_cards.size() >=2:
		return
	if revealed[index]:
		return
	revealed[index]  =true
	card_buttons[index].texture_normal= card_faces[card_values[index]]
	selected_cards.append(index)
	if selected_cards.size()==2:
		await check_match()
func check_match():
	var first = selected_cards[0]
	var second = selected_cards[1]
	if card_values[first]== card_values[second]:
		matched_pairs +=1
		selected_cards.clear()
		if matched_pairs == 3:
			finish_game()
	else:
		status.text= "Not a match!"
		await get_tree().create_timer(1.0).timeout
		for index in selected_cards:
			revealed[index] = false
			card_buttons[index].texture_normal= card_back
		selected_cards.clear()
		status.text = "find all the matching pairs!"
func finish_game():
	game_over = true
	status.text = "you found all the pairs!"
	game_finished.emit(10.0)
	hide()
	$"../owner_scene".owner_mood += 10.0
func reset_game():
	card_values = [0,0,1,1,2,2]
	card_values.shuffle()
	selected_cards.clear()
	matched_pairs = 0
	game_over=false
	for i in range(card_buttons.size()):
		revealed[i] = false
		card_buttons[i].texture_normal = card_back
		card_buttons[i].texture_pressed= card_back
	status.text="Find all matching pairs!"
