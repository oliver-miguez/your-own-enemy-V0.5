extends "res://Scripts/State.gd"

@export var walk_state:State
@export var jump_state:State

func on_enter():
	if father.last_direction > 0:
		animation_player.play("Idle")
	else:
		animation_player.play("Idle2")

func state_process(_delta: float) -> void:
	var is_jumping = Input.is_action_pressed("Arriba")
	
	if father.is_on_floor() and is_jumping:
		next_state = jump_state
		return
	
	if father.velocity.x != 0:
		next_state = walk_state
		return

func on_exit():
	pass
