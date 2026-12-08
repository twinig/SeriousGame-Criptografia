extends Node

var notas := ""
var concluido := false   # vira true ao chegar na página final

# --- César: desloca cada letra A-Z em "deslocamento" posições ---
func cesar(texto: String, deslocamento: int, decifrar := false) -> String:
	if decifrar:
		deslocamento = -deslocamento
	var saida := ""
	for c in texto.to_upper():
		var cod: int = c.unicode_at(0)
		if cod >= 65 and cod <= 90:
			saida += char(posmod(cod - 65 + deslocamento, 26) + 65)
		else:
			saida += c
	return saida


# --- Vigenère: César com um deslocamento diferente para cada letra da chave ---
func vigenere(texto: String, chave: String, decifrar := false) -> String:
	# Limpa a chave: só letras A-Z
	var k := ""
	for c in chave.to_upper():
		var cod: int = c.unicode_at(0)
		if cod >= 65 and cod <= 90:
			k += c
	if k.is_empty():
		return texto

	var saida := ""
	var j := 0  # índice da chave: só avança quando o caractere é letra
	for c in texto.to_upper():
		var cod: int = c.unicode_at(0)
		if cod >= 65 and cod <= 90:
			var desloc: int = k.unicode_at(j % k.length()) - 65
			if decifrar:
				desloc = -desloc
			saida += char(posmod(cod - 65 + desloc, 26) + 65)
			j += 1
		else:
			saida += c
	return saida


# --- Base64: CODIFICAÇÃO, não cifra. Não existe chave. ---
func base64_codificar(texto: String) -> String:
	return Marshalls.utf8_to_base64(texto)


func base64_decodificar(texto: String) -> String:
	var r := Marshalls.base64_to_utf8(texto.strip_edges())
	if r.is_empty() and not texto.strip_edges().is_empty():
		return "(texto Base64 inválido)"
	return r
