extends Node2D
var player_in_area = false
var num_lib: int
var dialogue_active = false

func _ready():
	Dialogic.timeline_ended.connect(_on_dialogue_finished)

func _process(_delta):
	if player_in_area and Input.is_action_just_pressed("TextAction") :
		if not dialogue_active:
			dialogue_active = true
			ManageMovement.can_move = false
			if num_lib == 1:
				Dialogic.start("res://Dialogic/Timeline/11ºLibro1Toch.dtl")
			elif num_lib == 2:
				Dialogic.start("res://Dialogic/Timeline/12ºLibro2.dtl")
			elif num_lib == 3:
				Dialogic.start("res://Dialogic/Timeline/13ºLibro3.dtl")
			else:
				print("Error al recibir el número del libro")

func _on_dialogue_finished():
	ManageMovement.can_move = true
	dialogue_active = false


func _on_libro_1_body_entered(body: Node2D) -> void:
	if body.name == "Personaje_Principal": # Assuming the player node's name is "Personaje_Principal"
		player_in_area = true
		num_lib = 1
func _on_libro_1_body_exited(body: Node2D) -> void:
	if body.name == "Personaje_Principal": # Assuming the player node's name is "Personaje_Principal"
		player_in_area = false


func _on_libro_2_body_entered(body: Node2D) -> void:
	if body.name == "Personaje_Principal": # Assuming the player node's name is "Personaje_Principal"
		player_in_area = true
		num_lib = 2
func _on_libro_2_body_exited(body: Node2D) -> void:
	if body.name == "Personaje_Principal": # Assuming the player node's name is "Personaje_Principal"
		player_in_area = false


func _on_libro_3_body_entered(body: Node2D) -> void:
	if body.name == "Personaje_Principal": # Assuming the player node's name is "Personaje_Principal"
		player_in_area = true
		num_lib = 3
func _on_libro_3_body_exited(body: Node2D) -> void:
	if body.name == "Personaje_Principal": # Assuming the player node's name is "Personaje_Principal"
		player_in_area = false
