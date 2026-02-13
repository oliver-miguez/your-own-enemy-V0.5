extends "res://Scripts/State.gd"

@export var idle_state:State

func on_enter():
	animation_player.play("Hit")
	

func on_exit():
	pass
