extends "res://Scripts/State.gd"

@export var walk_state:State
@export var idle_state:State

func on_enter():
	animation_player.play("Jump")

func state_process(_delta: float) -> void:
	if father.is_on_floor():
		if father.velocity.x != 0:
			next_state = walk_state
			return
		else:
			if is_zero_approx(father.velocity.x):
				next_state = idle_state
				return

func on_exit():
	pass
