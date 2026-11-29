extends Area2D

@onready var pounding_station: Node2D = $"../PoundingStation"
@onready var owner_scene: CharacterBody2D = $"../owner_scene"


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_body_entered(body: CharacterBody2D) -> void:
	if body.is_in_group("player"):
		pounding_station.visible = true
		$"../Player".visible = false
		owner_scene.visible =false
