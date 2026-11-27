extends Node
@export var player_scene: CharacterBody2D
@export var owner_scene: CharacterBody2D
@export var interaction_distance := 60.0
@export var activity_menu: Control
var can_interact := false
var player_in_range:= false
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if player_scene== null or owner_scene== null:
		return
	
	
func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("interact"):
		print("e input received")
		if can_interact:
			print("player can interact")
			if owner_scene.owner_mood <= 70:
				activity_menu.open_menu()
		else:
			print("owner dont want to be w u")
func _ready():
	var area= owner_scene.get_node("InteractionArea")
	area.body_entered.connect(_on_body_entered)
	area.body_exited.connect(_on_body_exited)
func _on_body_entered(body):
	if body.is_in_group("player"):
		
		player_in_range=true
		can_interact = true
func _on_body_exited(body):
	if body.is_in_group("player"):
		player_in_range =false
		can_interact =false

#func _unhandled_input(event):
	#if event.is_action_pressed("interact") and not event.is_echo():
		#check_interaction()
		#if can_interact:
			#owner_scene.get_node("ActivityMenu").open_menu()
