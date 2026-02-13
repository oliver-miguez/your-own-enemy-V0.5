extends Node

var can_move = true
var lucidez = 50
var spawn_position:Vector2 = Vector2(-567,481)
var spawn_position2:Vector2 = Vector2(1006,414)
var use_spawn_position = false
var use_spawn_position2 = false

var first_time_zona1 = true

func reset():
	can_move = true
	lucidez = 50
	spawn_position = Vector2(-567,481)
	spawn_position2 = Vector2(1006,414)
	use_spawn_position = false
	use_spawn_position2 = false
	first_time_zona1 = true
