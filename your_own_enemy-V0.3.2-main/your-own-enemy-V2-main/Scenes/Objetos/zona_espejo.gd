extends Node2D


func _ready() -> void:
	Dialogic.timeline_ended.connect(_on_dialogue_finished)
	Dialogic.start("res://Dialogic/Timeline/Dialogoc Final.dtl")


func _process(_delta: float) -> void:
	ManageMovement.can_move = false

func _on_dialogue_finished():
	#Transición y creditos
	get_tree().change_scene_to_file("res://UI/creditos.tscn")
