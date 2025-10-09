extends Node
class_name DSLParser

# -------------------------------
# Função principal de validação
# -------------------------------
func validate_script(path: String) -> bool:
	var file := FileAccess.open(path, FileAccess.READ)
	if file == null:
		printerr("Erro ao abrir o arquivo: " + path)
		return false

	var text := file.get_as_text()
	file.close()

	var lines = text.split("\n", false)
	var success := true
	var current_block := ""

	for i in range(lines.size()):
		var line := lines[i].strip_edges()
		if line == "":
			continue

		# Detecta início de blocos
		if line.begins_with("LEVEL") or line.begins_with("PLAYER") or line.begins_with("RANKED"):
			if not _check_block_header(line):
				_print_error(i, "Cabeçalho de bloco inválido: " + line)
				success = false
			else:
				current_block = line.split(" ")[0]
			continue

		# Detecta fechamento de blocos
		if line == "}":
			current_block = ""
			continue

		# Validação de propriedades dentro de blocos
		if current_block != "":
			if not _check_property(line):
				_print_error(i, "Propriedade inválida: " + line)
				success = false

	return success

# -------------------------------
# Valida cabeçalhos dos blocos
# -------------------------------
func _check_block_header(line: String) -> bool:
	var regex := RegEx.new()
	regex.compile(r'^(LEVEL|PLAYER|RANKED)\s+"[^"]+"\s*{$')
	return regex.search(line) != null

# -------------------------------
# Valida propriedades (chave: valor)
# -------------------------------
func _check_property(line: String) -> bool:
	var regex := RegEx.new()
	regex.compile(r'^[a-z_]+\s*:\s*("[^"]+"|\d+(\.\d+)?|true|false)\s*,?$')
	return regex.search(line) != null

# -------------------------------
# Exibe erros com linha
# -------------------------------
func _print_error(line_number: int, message: String) -> void:
	printerr("[Erro linha " + str(line_number + 1) + "] " + message)
