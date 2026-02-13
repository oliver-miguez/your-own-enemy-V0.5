extends Control

@onready var marco = $Marco
@onready var animation_player = $AnimationPlayer
@onready var hide_timer = $HideTimer
@onready var runas_nodes = $HBoxContainer.get_children()
@onready var label = $Label
@onready var label_2 = $Label2

var runas_actuales = 0
var runas_max = 5


func _ready():
	marco.visible = false
	label.visible = false
	label_2.visible = false
	
	for r in runas_nodes:
		r.visible = false
		
## Muestra la UI
func mostrar_ui():
	marco.visible = true
	label.visible = true
	label_2.visible = true
	hide_timer.start()
	
## Contador para ocular la UI
func _on_hide_timer_timeout():
	animation_player.play("Hide_UI")

## Cuando se gana una runa
func ganar_runa():
	if runas_actuales >= runas_max:
		return
	var runa = runas_nodes[runas_actuales]
	runas_actuales += 1
	runa.visible = true
	animation_player.play("Show_UI")
	mostrar_ui()
	
## Cuando se pierde una runa
func perder_runa():
	if runas_actuales <= 0:
		return
	
	runas_actuales -= 1
	var runa = runas_nodes[runas_actuales]
	
	# Aseguramos que la runa siga visible hasta que la animación termine
	runa.visible = true
	
	# Reproducir animación de desaparición o fade (usando tu animación "Show_UI")
	animation_player.play("Show_UI")
	
	# Mantener la UI visible mientras la animación ocurre
	mostrar_ui()
	
	# Opcional: conectar al final de la animación para ocultar la runa
	animation_player.animation_finished.connect(func(anim_name):
		if anim_name == "Show_UI":
			runa.visible = false
	)
