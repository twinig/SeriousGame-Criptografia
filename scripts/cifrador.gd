extends VBoxContainer

enum Modo { CESAR, VIGENERE, BASE64 }

@onready var modo: OptionButton = $Modo
@onready var texto: LineEdit = $Texto
@onready var chave: LineEdit = $Chave
@onready var botao_cifrar: Button = $Botoes/BotaoCifrar
@onready var botao_decifrar: Button = $Botoes/BotaoDecifrar
@onready var saida: Label = $Saida


func _ready() -> void:
	modo.add_item("César", Modo.CESAR)
	modo.add_item("Vigenère", Modo.VIGENERE)
	modo.add_item("Base64", Modo.BASE64)
	modo.item_selected.connect(func(_i): _atualizar_modo())
	botao_cifrar.pressed.connect(_cifrar)
	botao_decifrar.pressed.connect(_decifrar)
	_atualizar_modo()


func _atualizar_modo() -> void:
	match modo.get_selected_id():
		Modo.CESAR:
			chave.editable = true
			chave.placeholder_text = "Deslocamento"
			botao_cifrar.text = "Cifrar"
			botao_decifrar.text = "Decifrar"
		Modo.VIGENERE:
			chave.editable = true
			chave.placeholder_text = "Palavra-chave"
			botao_cifrar.text = "Cifrar"
			botao_decifrar.text = "Decifrar"
		Modo.BASE64:
			chave.editable = false	
			botao_cifrar.text = "Codificar"
			botao_decifrar.text = "Decodificar"
	saida.text = ""


func _cifrar() -> void:
	saida.text = _aplicar(false)


func _decifrar() -> void:
	saida.text = _aplicar(true)


func _aplicar(decifrar: bool) -> String:
	match modo.get_selected_id():
		Modo.CESAR:
			return Cripto.cesar(texto.text, chave.text.to_int(), decifrar)
		Modo.VIGENERE:
			return Cripto.vigenere(texto.text, chave.text, decifrar)
		Modo.BASE64:
			if decifrar:
				return Cripto.base64_decodificar(texto.text)
			return Cripto.base64_codificar(texto.text)
	return ""
