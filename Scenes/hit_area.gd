extends Area2D
@export var pestle: Node2D
@export var plate_bounds: Node2D
var is_holding:= false
var home_position: Vector2
var drag_offset:= Vector2.ZERO
@export var move_speed := 15.0
@export var return_speed := 10.0
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	home_position= pestle.global_position
	input_pickable = true
func _input_event(viewport: Viewport, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseButton:
		if event.button_index==MOUSE_BUTTON_LEFT:
			if event.pressed:
				is_holding = true
				drag_offset  =(
					pestle.global_position - get_global_mouse_position()
				)
func _input(event):
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT:
			if not event.pressed:
				is_holding = false

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if is_holding:
		var target = get_global_mouse_position() + drag_offset
		target= clamp_to_plate(target)
		pestle.global_position.lerp(target, minf(move_speed * delta, 1.0))
	else:
		pestle.global_position= pestle.global_position.lerp(
			home_position, minf(return_speed *delta, 1.0)
		)
func clamp_to_plate(target: Vector2) -> Vector2:
	var collision = plate_bounds.get_node("CollisionShape2D")
	var shape= collision.shape as RectangleShape2D
	var local_target = plate_bounds.to_local(target)
	var half_size = shape.size/2.0
	
	local_target.x = clampf(
		local_target.x,
		-half_size.x,
		half_size.x)
	local_target.y = clampf(
		local_target.y,
		-half_size.y,
		half_size.y)
	return plate_bounds.to_global(local_target)
