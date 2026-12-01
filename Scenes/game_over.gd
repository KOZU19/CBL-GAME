extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Dialogic.start("over")
	Dialogic.timeline_ended.connect(_on_dialog_finished)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
func _on_dialog_finished():
	get_tree().change_scene_to_file("res://Scenes/Menu.tscn")
