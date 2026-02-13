extends "res://Scripts/State.gd"
@export var idle_state: State
@export var jump_state: State
func on_enter():
	animation_player.play("Walk")
	
func state_process(_delta: float) -> void:
	var is_jumping = Input.is_action_pressed("Arriba")
	
	if father.is_on_floor() and is_jumping:
		next_state = jump_state
		return
		
	if is_zero_approx(father.velocity.x):
		next_state = idle_state
		return

func on_exit():
	pass
