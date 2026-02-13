extends Control
@onready var animation_player = $AnimationPlayer
@onready var audio_stream_player_2d = $AudioStreamPlayer2D
func _ready():
	animation_player.play("Trans")
	audio_stream_player_2d.play()
	Dialogic.start("res://Dialogic/Timeline/INTRO.dtl")
	Dialogic.timeline_ended.connect(_on_dialogue_finished)	
	Dialogic.signal_event.connect(_on_dialogic_signals)




func _on_audio_stream_player_2d_finished():
	audio_stream_player_2d.play()
	


func _on_dialogue_finished():
	animation_player.play("FinTrans")
	await animation_player.animation_finished
	get_tree().change_scene_to_file("res://Scenes/zona_1_entrada.tscn")
	
func _on_dialogic_signals(arg:String):
	if arg == "end_game":
		get_tree().quit()
