extends Node
@onready var parser := DSLParser.new()

func _ready():
	var path := "res://teste_sucesso.txt"  # troque para teste_falha.txt depois
	print("Analisando:", path)
	
	var ok := parser.validate_script(path)
	if ok:
		print("✅ Script válido! Nenhum erro encontrado.")
	else:
		print("❌ Erros encontrados no script.")
