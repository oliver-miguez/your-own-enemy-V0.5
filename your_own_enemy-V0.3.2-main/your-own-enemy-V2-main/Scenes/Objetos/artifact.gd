extends Node2D
var player_in_area = false

func _ready():
	Dialogic.timeline_ended.connect(_on_dialogue_finished)

func _process(_delta):
	if player_in_area and Input.is_action_just_pressed("TextAction"):
		ManageMovement.can_move = false
		Dialogic.start("")

func _on_area_2d_body_entered(body):
	print("Algo dentro del area")
	if body.name == "Personaje_Principal": # Assuming the player node's name is "Personaje_Principal"
		player_in_area = true

func _on_area_2d_body_exited(body):
	if body.name == "Personaje_Principal": # Assuming the player node's name is "Personaje_Principal"
		player_in_area = false

func _on_dialogue_finished():
	ManageMovement.can_move = true
