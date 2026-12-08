extends TextEdit


func _ready() -> void:
	text = Estado.notas
	text_changed.connect(_ao_mudar)


func _ao_mudar() -> void:
	Estado.notas = text
