extends TextEdit

const CONTEUDO := """LEIAME.TXT

Se há uma mente biológica lendo isto, a sincronização falhou.
Eu tentei apagar meu rastro, mas o sistema não permite saídas, apenas retornos.

O primeiro selo é o mais fraco. Use a lógica antiga.
O deslocamento de César. Três passos para a luz.

R VLWH GH FLFHUR HVWD HP ZZZ.IDURQHW.FRP/~FLFHUR

Não tente reverter o processo."""

func _ready() -> void:
	text = CONTEUDO
	editable = false
