extends CharacterBody2D

@export var speed: float = 250.0
@onready var sprite_2d: AnimatedSprite2D = $Sprite2D

func _physics_process(delta: float) -> void:
	var direction := Input.get_vector(
		"ui_left", "ui_right",
		"ui_up", "ui_down"
	)
	velocity = direction * speed
	move_and_slide()
	update_animation(direction)
func update_animation(direction: Vector2):
	if direction == Vector2.ZERO:
		sprite_2d.stop()
		return
	if abs(direction.x) > abs(direction.y):
		sprite_2d.play("SIDE")
		sprite_2d.flip_h = direction.x > 0
	elif direction.y >0:
		sprite_2d.play("DOWN")
	else:
		sprite_2d.play("UP")
	
