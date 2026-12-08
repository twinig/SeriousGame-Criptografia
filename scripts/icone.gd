extends VBoxContainer

@export var nome := "Programa"
@export var app_cena: PackedScene   # o conteúdo que vai dentro da janela
@export var imagem: Texture2D

@onready var tex: TextureRect = $Imagem
@onready var rotulo: Label = $Rotulo


func _ready() -> void:
	rotulo.text = nome
	if imagem:
		tex.texture = imagem


var ultimo_clique := 0

func _gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.pressed \
			and event.button_index == MOUSE_BUTTON_LEFT:
		print("clique recebido no icone")
		var agora := Time.get_ticks_msec()
		if agora - ultimo_clique < 500:
			print("duplo clique detectado")
			abrir()
		ultimo_clique = agora
func abrir() -> void:
	var janelas := get_tree().current_scene.get_node("Janelas")
	var j = preload("res://cenas/janela.tscn").instantiate()
	j.titulo = nome
	janelas.add_child(j)
	j.position = Vector2(120, 80)
	if app_cena:
		j.definir_conteudo(app_cena.instantiate())
