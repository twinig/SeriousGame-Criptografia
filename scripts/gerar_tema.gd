@tool
extends EditorScript

const FACE := Color("c0c0c0")
const BRANCO := Color("ffffff")
const CLARO := Color("dfdfdf")
const SOMBRA := Color("808080")
const PRETO := Color("000000")
const AZUL := Color("000080")


# Cria uma borda 3D estilo Win95 (elevada = botão, afundada = campo de texto)
func _bevel(elevado: bool, face: Color = FACE) -> StyleBoxTexture:
	var n := 6
	var img := Image.create(n, n, false, Image.FORMAT_RGBA8)
	img.fill(face)

	var tl_ext: Color = BRANCO if elevado else SOMBRA
	var tl_int: Color = CLARO if elevado else PRETO
	var br_ext: Color = PRETO if elevado else BRANCO
	var br_int: Color = SOMBRA if elevado else CLARO

	for k in 2:
		var tl: Color = tl_ext if k == 0 else tl_int
		var br: Color = br_ext if k == 0 else br_int
		for i in range(k, n - k):
			img.set_pixel(i, k, tl)
			img.set_pixel(k, i, tl)
		for i in range(k, n - k):
			img.set_pixel(i, n - 1 - k, br)
			img.set_pixel(n - 1 - k, i, br)

	var sb := StyleBoxTexture.new()
	sb.texture = ImageTexture.create_from_image(img)
	sb.texture_margin_left = 2
	sb.texture_margin_top = 2
	sb.texture_margin_right = 2
	sb.texture_margin_bottom = 2
	sb.set_content_margin_all(4)
	return sb


func _run() -> void:
	var t := Theme.new()
	t.default_font_size = 14

	# Panel (janelas, barra de tarefas)
	t.set_stylebox("panel", "Panel", _bevel(true))

	# Button
	t.set_stylebox("normal", "Button", _bevel(true))
	t.set_stylebox("hover", "Button", _bevel(true))
	t.set_stylebox("pressed", "Button", _bevel(false))
	t.set_stylebox("disabled", "Button", _bevel(true))
	t.set_stylebox("focus", "Button", StyleBoxEmpty.new())
	for c in ["font_color", "font_hover_color", "font_pressed_color",
			"font_focus_color", "font_hover_pressed_color"]:
		t.set_color(c, "Button", PRETO)
	t.set_color("font_disabled_color", "Button", SOMBRA)

	# Label
	t.set_color("font_color", "Label", PRETO)

	# LineEdit (campo de texto: afundado, fundo branco)
	t.set_stylebox("normal", "LineEdit", _bevel(false, BRANCO))
	t.set_stylebox("focus", "LineEdit", _bevel(false, BRANCO))
	t.set_stylebox("read_only", "LineEdit", _bevel(false, FACE))
	t.set_color("font_color", "LineEdit", PRETO)
	t.set_color("font_uneditable_color", "LineEdit", PRETO)
	t.set_color("font_placeholder_color", "LineEdit", SOMBRA)
	t.set_color("caret_color", "LineEdit", PRETO)
	t.set_color("selection_color", "LineEdit", AZUL)
	t.set_color("font_selected_color", "LineEdit", BRANCO)

	# TextEdit (Bloco de Notas)
	t.set_stylebox("normal", "TextEdit", _bevel(false, BRANCO))
	t.set_stylebox("focus", "TextEdit", _bevel(false, BRANCO))
	t.set_stylebox("read_only", "TextEdit", _bevel(false, BRANCO))
	t.set_color("font_color", "TextEdit", PRETO)
	t.set_color("font_readonly_color", "TextEdit", PRETO)
	t.set_color("font_placeholder_color", "TextEdit", SOMBRA)
	t.set_color("caret_color", "TextEdit", PRETO)
	t.set_color("selection_color", "TextEdit", AZUL)
	t.set_color("font_selected_color", "TextEdit", BRANCO)

	# RichTextLabel (páginas do navegador)
	t.set_stylebox("normal", "RichTextLabel", _bevel(false, BRANCO))
	t.set_stylebox("focus", "RichTextLabel", StyleBoxEmpty.new())
	t.set_color("default_color", "RichTextLabel", PRETO)

	# Variações: barra de título azul e título branco
	t.set_type_variation("BarraTitulo", "Panel")
	var azul := StyleBoxFlat.new()
	azul.bg_color = AZUL
	t.set_stylebox("panel", "BarraTitulo", azul)

	t.set_type_variation("TituloJanela", "Label")
	t.set_color("font_color", "TituloJanela", BRANCO)

	var erro := ResourceSaver.save(t, "res://assets/win95.tres")
	print("Tema salvo. Código: ", erro, " (0 = OK)")
