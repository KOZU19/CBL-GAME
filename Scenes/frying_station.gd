#extends Control
#signal ready_geprek
#signal chicken_discarded
#@onready var pan: TextureRect = $Pan
#@onready var chicken: TextureRect = $Chicken
#@onready var progress_bar: ProgressBar = $ProgressBar
#@onready var button: Button = $Button
#@onready var result: Label = $Result
#@onready var prep_area: Control = $PrepArea
#var prep_pos:= Vector2.ZERO
#var drag_start_pos := Vector2.ZERO
#var is_dragging := false
#var is_frying := false
#var cooking_time := 0.0
#var cooking_speed := 20.0
#var chicken_in_pan := false
#var chicken_stage := "raw"
#var perfect_min := 70.0
#var perfect_max := 80.0
#var chicken_home_pos := Vector2.ZERO
## Called when the node enters the scene tree for the first time.
#func _ready() -> void:
	#prep_pos = prep_area.global_position
	#chicken.global_position = prep_pos
	#chicken_home_pos = chicken.global_position
	#progress_bar.min_value = 0
	#progress_bar.max_value = 100
	#progress_bar.value = 0
	#button.pressed.connect(_on_button_pressed)
	#button.hide()
	#result.text = "Drag chicken into the pan!"
	#prep_pos = prep_area.global_position + (
		#prep_area.size - chicken.size
	#) / 2
#
## Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(delta: float) -> void:
	#if is_frying:
		#cooking_time += cooking_speed * delta
		#cooking_time = minf(cooking_time, 100.0)
		#progress_bar.value = cooking_time
		#update_chicken_stage()
		#if cooking_time >= 100.0:
			#chicken_stage = "burnt"
			#is_frying = false
#func _input(event: InputEvent) -> void:
	#if event is InputEventMouseButton:
		#if event.button_index != MOUSE_BUTTON_LEFT:
			#return
			#
		#if event.pressed:
			#if chicken.get_global_rect().has_point(get_global_mouse_position()):
				#print("chicken clicked!")
				#is_dragging = true
		#elif is_dragging:
			#is_dragging = false
			#check_chicken_drop()
	#elif event is InputEventMouseMotion and is_dragging:
		#chicken.global_position = get_global_mouse_position()- chicken.size /2
#func check_chicken_drop():
	#if pan.get_global_rect().intersects(chicken.get_global_rect()):
		#if not chicken_in_pan:
			#chicken_in_pan = true
			#is_frying = true
			#button.show()
			#result.text= "cooking"
	#else:
		#chicken.global_position = pan.global_position +(pan.size - chicken.size) / 2
		#
#func update_chicken_stage():
	#var new_stage := ""
	#if cooking_time < 30.0:
		#chicken_stage = "raw"
	#elif cooking_time < perfect_min:
		#chicken_stage = "cooking"
	#elif cooking_time <= perfect_max:
		#chicken_stage = "perfect"
	#else:
		#chicken_stage = "burnt"
	#if new_stage == chicken_stage:
		#return
	#chicken_stage = new_stage
	#match chicken_stage:
		#"raw":
			#chicken.modulate = Color.WHITE
		#"cooking":
			#chicken.modulate = Color(1.0, 0.85, 0.55)
		#"perfect":
			#chicken.modulate= Color(1.0, 0.68,0.25)
		#"burnt":
			#chicken.modulate = Color(0.35, 0.25, 0.2)
#func _on_button_pressed():
	#if not chicken_in_pan:
		#return
	#is_frying = false
	#button.hide()
	#chicken_in_pan = false
	#if chicken_stage == "perfect":
		#result.text = "perfect!"
		#ready_geprek.emit()
	#elif chicken_stage== "raw":
		#result.text= "undercook - fry again!"
		#chicken.global_position = prep_pos
	#else:
		#result.text = "Burnt  -discarded!"
		#chicken_discarded.emit()
	#button.hide()
