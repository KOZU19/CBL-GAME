extends CanvasLayer
signal mood_gain_requested(amount:float)
signal activity_finished(total_gain: float)
@export var duration_seconds:= 30.0
@export var mood_gain_per_seconds = 0.5
var elapsed_seconds := 0.0
var total_mood_gain := 0.0
var finished := false
@onready var timer: Label = $Control/Timer
@onready var button: Button = $Control/Button
@onready var owner_scene: CharacterBody2D = $owner_scene

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	button.pressed.connect(finish_activity)
	$Control/AnimatedSprite2D.play("default")
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	owner_scene.owner_mood +=5
	if finished:
		return
	var remaining_duration = duration_seconds - elapsed_seconds
	var time_to_add = minf(delta, remaining_duration)
	elapsed_seconds += time_to_add
	var mood_gain = mood_gain_per_seconds * time_to_add
	total_mood_gain += mood_gain
	if mood_gain >0.0:
		mood_gain_requested.emit(mood_gain)
	update_timer_display()
	if elapsed_seconds >= duration_seconds:
		finish_activity()
func update_timer_display() -> void:
	var remaining = maxi(0, int(ceil(duration_seconds - elapsed_seconds)))
	var minutes = int(remaining / 60)
	var seconds = remaining %60
	timer.text = "Time Together: %02d:%02d" % [
		minutes, seconds
	]
func  finish_activity() -> void:
	
	print("kelar")
	if finished:
		return
	finished = true
	activity_finished.emit(total_mood_gain)
	queue_free()


func _on_button_pressed() -> void:
	pass
	#queue_free()
