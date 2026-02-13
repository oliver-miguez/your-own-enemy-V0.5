extends Node2D
@onready var audio_stream_player_2d = $AudioStreamPlayer2D
@onready var magia_pagana = $CanvasLayer/MagiaPaganaBar
@onready var return_point = $ReturnPoint

@onready var animation_player = $AnimationPlayer
var in_dialogue = false
func _ready():
	animation_player.play("trans")
	Dialogic.signal_event.connect(_on_dialogic_signals)
	audio_stream_player_2d.play()
	Dialogic.timeline_ended.connect(_on_dialogue_finished)
	
	if ManageMovement.first_time_zona1:
		ManageMovement.can_move = false
		Dialogic.start("res://Dialogic/Timeline/1º_Entrar_Mansion.dtl")
		ManageMovement.first_time_zona1 = false
	else:
		ManageMovement.can_move = true
	
func _on_dialogue_finished():
	ManageMovement.can_move = true


func _on_audio_stream_player_2d_finished():
	audio_stream_player_2d.play()


func _on_dialogic_signals(arg:String):
	if arg == "stop_music":
		audio_stream_player_2d.stop()
	elif arg == "play_music":
		audio_stream_player_2d.play()
