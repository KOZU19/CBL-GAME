extends CharacterBody2D
signal owner_needs_company
signal owner_mood_changed(value:float)
@export var move_speed := 60.0
@export var mood_decrease_rate := 2.0
var owner_mood := 100.0
var need_company := false
var walk_dir :=  Vector2.ZERO
@onready var mood_timer: Timer = $MoodTimer
@onready var sprite_2d: AnimatedSprite2D = $Sprite2D
@onready var circle: Sprite2D = $Circle

var walk_timer:= 0.0
var mood_paused := false
func _ready():
	var tween = create_tween()
	tween.set_loops()
	tween.tween_property(circle, "modulate", Color(1, 1, 1, 0.2), 0.8)
	tween.tween_property(circle, "modulate", Color(1,1,1, 0.7), 0.8)
	
	mood_timer.timeout.connect(_on_mood_timeout)
	mood_timer.start()
	randomize()
	choose_walk_direction()
func _physics_process(delta: float) -> void:
	walk_timer -= delta
	if walk_timer <= 0.0:
		choose_walk_direction()
	velocity = walk_dir * move_speed
	update_animation()
	move_and_slide()
func _process(delta: float) -> void:
	if mood_paused:
		return
	owner_mood = maxf(owner_mood - mood_decrease_rate * delta, 0.0)
	if owner_mood <= 30.0 and not need_company:
		need_company  =true
		owner_needs_company.emit()
	owner_mood_changed.emit(owner_mood)
func choose_walk_direction():
	var directions=[
		Vector2.UP,
		Vector2.DOWN,
		Vector2.LEFT,
		Vector2.RIGHT,
		Vector2.ZERO
	]
	walk_dir = directions.pick_random()
	walk_timer = randf_range(2.0, 4.0)
func spend_time_with_owner():
	owner_mood  = minf(owner_mood + 30.0, 100.0)
	if owner_mood > 30.0:
		need_company  =false
	owner_mood_changed.emit(owner_mood)
func _on_mood_timeout():
	owner_mood = maxf(owner_mood - mood_decrease_rate, 0.0)
	owner_mood_changed.emit(owner_mood)
	print("owner mood: ", owner_mood)
func reset_owner_mood():
	owner_mood = 100.0
	need_company = false
	owner_mood_changed.emit(owner_mood)
func update_animation():
	if walk_dir == Vector2.ZERO:
		sprite_2d.stop()
		return
	if abs(walk_dir.x) > abs(walk_dir.y):
		sprite_2d.play("Side")
		if walk_dir.x > 0:
			sprite_2d.flip_h = true
		else:
			sprite_2d.flip_h = false
	else:
		if walk_dir.y>0:
			sprite_2d.play("Down")
		else:
			sprite_2d.play("up")
