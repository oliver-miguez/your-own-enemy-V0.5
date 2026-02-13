extends Node2D

@export var id_lapida: int

var player_in_area := false
var activa := false

@onready var animation_player: AnimationPlayer = $AnimationPlayer


# -------------------------------------------------
# READY — cargar estado guardado
# -------------------------------------------------

func _ready() -> void:

	# cargar estado persistente
	activa = PuzzleTumbas.tombs_activated[id_lapida]

	if activa:
		animation_player.play("activate")
	else:
		animation_player.play("deactivate")

	# evitar conexiones duplicadas
	if not Dialogic.signal_event.is_connected(_on_dialogic_signals):
		Dialogic.signal_event.connect(_on_dialogic_signals)

	if not Dialogic.timeline_ended.is_connected(_on_dialogue_finished):
		Dialogic.timeline_ended.connect(_on_dialogue_finished)


# -------------------------------------------------
# INPUT
# -------------------------------------------------

func _process(_delta: float) -> void:
	if player_in_area and Input.is_action_just_pressed("TextAction"):
		ManageMovement.can_move = false
		start_dialogue()


# -------------------------------------------------
# DIALOGOS
# -------------------------------------------------

func start_dialogue():
	match id_lapida:
		1: Dialogic.start("res://Dialogic/Timeline/Lapida1.dtl")
		2: Dialogic.start("res://Dialogic/Timeline/Lapida2timeline.dtl")
		3: Dialogic.start("res://Dialogic/Timeline/Lapida3timeline.dtl")
		4: Dialogic.start("res://Dialogic/Timeline/Lapida4timeline.dtl")
		5: Dialogic.start("res://Dialogic/Timeline/Lapida5timeline.dtl")


# -------------------------------------------------
# AREA DETECCION
# -------------------------------------------------

func _on_area_2d_body_entered(body):
	if body.name == "Personaje_Principal":
		player_in_area = true


func _on_area_2d_body_exited(body):
	if body.name == "Personaje_Principal":
		player_in_area = false


# -------------------------------------------------
# SEÑALES DIALOGIC — SOLO ESTA LAPIDA RESPONDE
# -------------------------------------------------

func _on_dialogic_signals(arg: String):

	# 🔥 solo responde si la señal coincide con su ID
	if arg == "lapida_toggle_%d" % id_lapida:
		set_active(!activa)


# -------------------------------------------------
# ACTIVAR / DESACTIVAR (persistente)
# -------------------------------------------------

func set_active(value: bool):

	activa = value

	# guardar estado global
	PuzzleTumbas.tombs_activated[id_lapida] = value

	if activa:
		animation_player.play("activate")
	else:
		animation_player.play("deactivate")

	manage_victoria_puzzle()


# -------------------------------------------------
# FIN DIALOGO
# -------------------------------------------------

func _on_dialogue_finished():
	ManageMovement.can_move = true


# -------------------------------------------------
# PUZZLE CHECK
# -------------------------------------------------
func manage_victoria_puzzle():
	# si la lápida central está activa, nunca se puede pasar
	if PuzzleTumbas.tombs_activated[3]:
		print("La lápida central bloquea la puerta")
		Dialogic.VAR.Puede_pasar_estatua = false
		return

	# ahora revisamos si las demás están activadas
	if PuzzleTumbas.tombs_activated[1] \
	and PuzzleTumbas.tombs_activated[2] \
	and PuzzleTumbas.tombs_activated[4] \
	and PuzzleTumbas.tombs_activated[5]:
		print("PUERTA ABIERTA")
		Dialogic.VAR.Puede_pasar_estatua = true
		$AudioStreamPlayer2D.play()
	else:
		print("Oye hay un error con el código")
		Dialogic.VAR.Puede_pasar_estatua = false
