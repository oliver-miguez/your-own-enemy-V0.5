extends Node2D

@onready var animation_player: AnimationPlayer = $AnimationPlayer

func _ready() -> void:
	animation_player.play("Creditos")
	await animation_player.animation_finished
	get_tree().quit()
