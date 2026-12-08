extends Panel

@export var titulo := "Janela"

var arrastando := false
var offset := Vector2.ZERO

@onready var barra: Panel = $VBox/Barra
@onready var label_titulo: Label = $VBox/Barra/HBox/Titulo
@onready var botao_fechar: Button = $VBox/Barra/HBox/BotaoFechar
@onready var conteudo: MarginContainer = $VBox/Conteudo


func _ready() -> void:
	label_titulo.text = titulo
	barra.gui_input.connect(_on_barra_gui_input)
	botao_fechar.pressed.connect(queue_free)


func _on_barra_gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		arrastando = event.pressed
		if arrastando:
			offset = get_global_mouse_position() - global_position
			move_to_front()  # traz a janela para cima das outras
	elif event is InputEventMouseMotion and arrastando:
		global_position = get_global_mouse_position() - offset


func definir_conteudo(no: Control) -> void:
	conteudo.add_child(no)
	var minimo := no.custom_minimum_size + Vector2(20, 50)
	custom_minimum_size = custom_minimum_size.max(minimo)
