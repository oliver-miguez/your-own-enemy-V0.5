extends Node2D
class_name PuertaSalida
var player_in_area = false
var dialogue_active = false
func _ready():
	Dialogic.timeline_ended.connect(_on_dialogue_finished)

func _process(_delta):
	if player_in_area and Input.is_action_just_pressed("TextAction"):
		if not dialogue_active:
			ManageMovement.can_move = false
			dialogue_active = true
			Dialogic.start("res://Dialogic/Timeline/2ºNoPuedesAbrirLaPuerta.dtl")

func _on_area_2d_body_entered(body):
	print("Algo dentro del area")
	if body.name == "Personaje_Principal": # Assuming the player node's name is "Personaje_Principal"
		player_in_area = true

func _on_area_2d_body_exited(body):
	if body.name == "Personaje_Principal": # Assuming the player node's name is "Personaje_Principal"
		player_in_area = false

func _on_dialogue_finished():
	ManageMovement.can_move = true
	dialogue_active = false
