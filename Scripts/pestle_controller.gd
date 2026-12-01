extends Area2D
class_name pestle_controller
signal chicken_finished
@export var pounding_zone: Area2D
@export var chicken_Sprite: Sprite2D
@export var chicken_stage: Array[Texture2D]
var home_position: Vector2
var is_dragging := false
var mouse_offset := Vector2.ZERO
var is_over_pounding_zone := false
var pound_time:= 0.0
var sprite_home_pos: Vector2
@onready var pestle_sprite: Sprite2D = $Sprite2D
@export var chicken_progress_bar: ProgressBar
var chicken_progress := 0.0
var progress_per_second := 25.0
var chicken_completed:= false
func _ready():
	sprite_home_pos = pestle_sprite.position
	home_position = global_position
	print("PESTLE SCRIPT READY")


func _input(event):
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT:

			# Klik ditekan
			if event.pressed:
				var mouse_pos = get_global_mouse_position()

				print("CLICK RECEIVED")

				if is_inside_shape($CollisionShape2D, mouse_pos):
					is_dragging = true
					mouse_offset = global_position - mouse_pos
					print("PESTLE PICKED")

			# Klik dilepaskan
			else:
				if is_dragging:
					return_home()
					print("PESTLE RELEASED")


func _process(delta):
	if is_dragging:
		var mouse_pos = get_global_mouse_position()
		global_position = mouse_pos + mouse_offset
		is_over_pounding_zone = is_inside_shape(pounding_zone.get_node("CollisionShape2D"), global_position)
		if is_over_pounding_zone:
			pound_time += delta
			pestle_sprite.position.y = (sprite_home_pos.y + sin(pound_time * 18.0) *4.0)
			if not chicken_completed:
				chicken_progress += progress_per_second * delta
				chicken_progress = minf(chicken_progress, 100.0)
				chicken_progress_bar.value = chicken_progress
				update_chicken_appearance()
				if chicken_progress >= 100.0:
					chicken_completed = true
					chicken_finished.emit()
					print("chicken completed")
		else:
			pound_time =0.0
			pestle_sprite.position = sprite_home_pos
	else:
		pestle_sprite.position = sprite_home_pos
func is_inside_shape(collision: CollisionShape2D, point: Vector2) -> bool:
	if collision.shape == null:
		return false

	var shape = collision.shape

	if shape is RectangleShape2D:
		var local_point = collision.to_local(point)
		var half_size = shape.size / 2

		return (
			abs(local_point.x) <= half_size.x
			and abs(local_point.y) <= half_size.y
		)

	return false


func return_home():
	is_dragging = false
	is_over_pounding_zone = false
	global_position = home_position
	pound_time = 0.0
	pestle_sprite.position = sprite_home_pos
	if chicken_completed:
		chicken_progress = 0.0 
		chicken_progress_bar.value = 0.0
		chicken_completed = false
func update_chicken_appearance():
	var stage = 0
	if chicken_progress >= 70:
		stage = 3
	elif chicken_progress >=40:
		stage = 2
	elif chicken_progress >= 15:
		stage = 1
	chicken_Sprite.texture = chicken_stage[stage]
