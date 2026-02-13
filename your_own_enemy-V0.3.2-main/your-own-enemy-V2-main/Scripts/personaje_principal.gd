extends CharacterBody2D
class_name Personaje_Principal

var SPEED = 100
const JUMP_FORCE = 300
const GRAVITY_VALUE = 980

@onready var state_machine = $FSM

# Sprites de la animación
@onready var idle = $Idle
@onready var walk = $Walk
@onready var jump = $Jump

# Guarda la dirección en la que mira el plater
var last_direction = 1

# Verifica si el reloj se abre
var opened_clock = false

# Manejar el sonido de caminar
@onready var pasos = $Pasos
var footstep_timer = 0.0
var footstep_interval = 0.4

# Recoge el valor de la magia de Dialogic
var total_magia_obtenida
var comprobar_cambio_magia

# Animación
@onready var animation_player: AnimationPlayer = $AnimationPlayer

@onready var magia_pagana_ui: Control = $Control

var ya_se_toco = false

func _ready():
	magia_pagana_ui.get_node("Mp").visible = false
	total_magia_obtenida = Dialogic.VAR.Magia
	Dialogic.signal_event.connect(_on_dialogic_signals)
	comprobar_cambio_magia = total_magia_obtenida
	print("Magia inicial: ", comprobar_cambio_magia)
	
	var str_magia = str(total_magia_obtenida)
	magia_pagana_ui.get_node("Mp").text = "Pagan Magic: "+ str_magia
	
	ManageMovement.can_move = true   # FIX

	if ManageMovement.use_spawn_position:
		global_position = ManageMovement.spawn_position
		velocity = Vector2.ZERO
		ManageMovement.use_spawn_position = false
		

	if ManageMovement.use_spawn_position2:
		global_position = ManageMovement.spawn_position2
		velocity = Vector2.ZERO
		ManageMovement.use_spawn_position2 = false
		

func _physics_process(delta):
	if not is_on_floor():
		manage_gravity(delta)
		
	state_machine._physics_process(delta)
	total_magia_obtenida = Dialogic.VAR.Magia # Actualiza constanmente el valor para revisar si hay cambios
	#print("can_move:", ManageMovement.can_move)
	
	update_magia_pagana_ui()
	manage_lucidez()
	manage_movement()
	manage_animations()
	manage_footsteps(delta)
	move_and_slide()



func update_magia_pagana_ui():
	var str_magia = str(total_magia_obtenida)
	magia_pagana_ui.get_node("Mp").text = "Pagan Magic: "+ str_magia


func manage_lucidez():
	if ManageMovement.lucidez < 30:
		SPEED = 50
	if ManageMovement.lucidez > 80:
		SPEED = 120
		
func manage_footsteps(delta):
	var caminando = abs(velocity.x) > 5 and is_on_floor() and ManageMovement.can_move
	
	if caminando:
		footstep_timer -= delta
		
		if footstep_timer <= 0:
			pasos.play()
			footstep_timer = footstep_interval
	else:
		footstep_timer = 0


func manage_movement():
	var directions = Input.get_axis("Izquierda","Derecha")
	var is_jumping = Input.is_action_pressed("Arriba")

	if ManageMovement.can_move == false:
		velocity.x  = 0
		return
	else:
		#print("Directions: ", directions) # Debug print
		if  is_on_floor():
			if is_jumping:
				velocity.y = -JUMP_FORCE
			# If on floor and no horizontal input, stop
			elif directions == 0:
				velocity.x = 0
		
		# Always allow horizontal movement input to affect velocity
		if directions != 0:
			velocity.x = directions * SPEED
			last_direction = directions # Recoge la posición a la que mira el player
		#print("Velocity.x: ", velocity.x) # Debug print


func manage_gravity(delta):
	velocity.y = velocity.y +(GRAVITY_VALUE * delta)

func manage_animations():
	if velocity.x > 0:
		idle.flip_h = false
		walk.flip_h = true
		jump.flip_h = true
	elif velocity.x < 0:
		idle.flip_h = false
		walk.flip_h = false
		jump.flip_h = false


func _on_dialogic_signals(arg:String):
	var anim_magia_ui = magia_pagana_ui.get_node("Al")
	
	if arg == "clock_opened":
		print("En clock_opened la magia vale = ", total_magia_obtenida)
		ManageMovement.can_move = false
		$AnimationPlayer.play("Hit")
		await animation_player.animation_finished

		Dialogic.VAR.Magia = total_magia_obtenida
		
		
		#MagiaPaganaV2.get_node("Al").play("label")
		#await MagiaPaganaV2.get_node("Al").animation_finished # Esperar a la del Autoload
		
		$AnimationPlayer.play("Idle")
		#await animation_player.animation_finished
		print("Acabando open_clock = ", total_magia_obtenida)

		print("Magia actualizada: ", total_magia_obtenida)		
		ManageMovement.can_move = true
		
	elif arg == "cambio_planta_baja":
		ManageMovement.can_move = true
		get_tree().change_scene_to_file("res://Scenes/zona_2_cocina.tscn")
	elif arg == "piano_correct":
		if ya_se_toco == false:
			ya_se_toco = true
			total_magia_obtenida += 5
			Dialogic.VAR.Magia = total_magia_obtenida

			anim_magia_ui.play("label")
			#MagiaPaganaV2.get_node("Al").play("label")
			#await animation_player.animation_finished

			print("Magia actualizada: ", total_magia_obtenida)
		
	elif arg == "piano_perdida":
		$AnimationPlayer.play("Hit")
		await animation_player.animation_finished
		$AnimationPlayer.play("Idle")
		total_magia_obtenida -= 5
		Dialogic.VAR.Magia = total_magia_obtenida

		anim_magia_ui.play("label")
		#MagiaPaganaV2.get_node("Al").play("label")
		#await animation_player.animation_finished
		print("Magia actualizada: ", total_magia_obtenida)
		
	elif arg == "espejo_fallo":
		total_magia_obtenida -= 5
		Dialogic.VAR.Magia = total_magia_obtenida

		anim_magia_ui.play("label")
		#MagiaPaganaV2.get_node("Al").play("label")
		#await animation_player.animation_finished
	
		print("Magia actualizada: ", total_magia_obtenida)
	
	elif arg == "return_zona1":
		ManageMovement.can_move = true
		ManageMovement.spawn_position = Vector2(-567, 481)
		ManageMovement.use_spawn_position = true
		get_tree().change_scene_to_file("res://Scenes/zona_1_entrada.tscn")
	elif arg == "enter_door3":
		ManageMovement.can_move = true
		get_tree().change_scene_to_file("res://Scenes/zona_3.tscn")

	elif arg == "regreso_3":
		ManageMovement.can_move = true
		ManageMovement.spawn_position2 = Vector2(1006,414)
		ManageMovement.use_spawn_position2 = true
		get_tree().change_scene_to_file("res://Scenes/zona_1_entrada.tscn")

	elif arg == "enter_door_statua":
		ManageMovement.can_move = true
		get_tree().change_scene_to_file("res://Scenes/zona_4.tscn")

	elif arg == "perdida_grande":
		total_magia_obtenida -= 100
		Dialogic.VAR.Magia = total_magia_obtenida

		anim_magia_ui.play("label")
	
	elif arg == "item":
		print("Tenemos la pieza del reloj")
		Dialogic.VAR.tenemos_item = true
		
	elif arg == "reloj_reparado":
		total_magia_obtenida += 30
		Dialogic.VAR.Magia = total_magia_obtenida

		anim_magia_ui.play("label")
	
	elif arg == "muerte":
		total_magia_obtenida -= 1000
		Dialogic.VAR.Magia = total_magia_obtenida
		anim_magia_ui.play("label")
		
		ManageMovement.reset()
		PuzzleTumbas.reset()
		get_tree().change_scene_to_file("res://UI/creditos.tscn")
		Dialogic.VAR.reiniciar_todo = true
		
		
	elif arg == "return_inicio":
		ManageMovement.can_move = true
		ManageMovement.spawn_position2 = Vector2(1006,414)
		ManageMovement.use_spawn_position2 = true
		get_tree().change_scene_to_file("res://Scenes/zona_1_entrada.tscn")

	elif arg == "zona_espejos":
		ManageMovement.can_move = false
		get_tree().change_scene_to_file("res://Scenes/Objetos/zona_espejo.tscn")
