# 🧩 Analisador da DSL - Protótipo Funcional (GDScript / Godot 4.5)

## 📘 Descrição

Este projeto implementa o **protótipo funcional do analisador da DSL (CraftLang)** em **GDScript**, utilizando a **Godot Engine 4.5**.

O programa é capaz de:
- Ler um arquivo `.txt` contendo um script da DSL;
- Validar linha por linha conforme as regras da gramática;
- Exibir uma mensagem de **sucesso** ou **erro de sintaxe**.

---

## 🗂️ Estrutura do Projeto

```
dsl-analisador-godot/
├── main.tscn
├── main.gd
├── teste_sucesso.txt
├── teste_falha.txt
└── README.md
```

---

## 🚀 Como Executar

### ✅ Opção 1 — Executar pelo Editor Godot

1. Abra a pasta do projeto na **Godot Engine 4.5**.  
2. No menu superior, vá em **Project → Project Settings → Application → Run → Main Scene** e defina `main.tscn` como cena principal.  
3. Clique em ▶️ **Play (F5)** para rodar o projeto.  
4. Veja o resultado no painel de **Output** na parte inferior da tela.

---

### ⚙️ Opção 2 — Executar via Terminal (modo headless)

Caso prefira rodar diretamente no terminal, utilize o comando abaixo  
(adaptado para o seu caminho de instalação no Windows):

```powershell
& "C:\Engines\Godot\Godot_v4.5-stable_win64.exe" --headless res://main.tscn
```

💡 Esse comando executa o projeto **sem abrir a interface gráfica** e mostra o resultado no console (modo ideal para avaliação automática).

---

## 🧪 Testes de Validação

Dois arquivos de teste acompanham o projeto:

| Arquivo | Descrição | Resultado Esperado |
|----------|------------|--------------------|
| `teste_sucesso.txt` | Script válido segundo a gramática | ✅ “Script válido!” |
| `teste_falha.txt` | Script com erro proposital | ❌ “Erro de sintaxe encontrado.” |

Para testar, altere o caminho do arquivo no início do `main.gd`:
```gdscript
var file_path = "res://teste_sucesso.txt"
```
ou
```gdscript
var file_path = "res://teste_falha.txt"
```

---

## 🧠 Funcionamento Interno

O script `main.gd` realiza:
1. Leitura do arquivo linha por linha;  
2. Ignora linhas vazias;  
3. Usa **expressões regulares (RegEx)** para validar comandos válidos (`criar` ou `desbloquear`);  
4. Exibe mensagens no console conforme o resultado da análise.

Exemplo de saída:

```
🔍 Analisando: res://teste_sucesso.txt
✅ Script válido!
```

ou

```
🔍 Analisando: res://teste_falha.txt
Erro na linha 2: comando inválido -> 'espada desbloquear'
❌ Erro de sintaxe encontrado.
```

---

## 🛠️ Requisitos

- **Godot Engine 4.5 (Win64 ou compatível)**
- Sistema Operacional: Windows 10 ou superior  
- Nenhuma dependência externa necessária

---

