# Template em Nim para gerar código repetitivo
# Este template usa macros e templates do Nim para evitar repetição de código

import strutils, sequtils

# Template básico para repetir operações
template repeatOps[T](items: seq[T], operation: untyped): untyped =
  ## Executa uma operação em cada item da sequência
  for item in items:
    operation

# Exemplo 1: Gerar múltiplas definições de constantes
template generateConstants(prefix: string, names: varargs[string], baseValue: int = 0) =
  ## Gera constantes com um prefixo comum e valores incrementais
  var counter = baseValue
  for name in names:
    echo "const ", prefix, name, " = ", counter
    inc(counter)

# Exemplo 2: Gerar procedures similares
template generateProcs(procNames: varargs[string], returnType: string = "int") =
  ## Gera procedures com estrutura similar
  for procName in procNames:
    echo "proc ", procName, "(): ", returnType, " ="
    echo "  return 0"
    echo ""

# Exemplo 3: Gerar campos de objeto/struct
template generateObjectFields(fieldNames: varargs[string], fieldType: string = "string") =
  ## Gera campos para um objeto
  for fieldName in fieldNames:
    echo "  ", fieldName, ": ", fieldType

# Exemplo 4: Gerar casos de teste
template generateTestCases(testNames: varargs[string]) =
  ## Gera estruturas de testes repetitivos
  for testName in testNames:
    echo "suite \"", testName, "\":"
    echo "  test \"basic ", testName, "\":"
    echo "    check true == true"
    echo ""

# Exemplo 5: Macro para gerar código em tempo de compilação
macro generateEnum(enumName: untyped, values: varargs[untyped]): untyped =
  ## Gera um enum com os valores especificados
  result = newNimNode(nnkEnumTy)
  result.add(newEmptyNode()) # Nome do enum
  
  for val in values:
    result.add(val)

# Demonstração de uso
echo "# =========================================="
echo "# Exemplo 1: Gerando Constantes"
echo "# =========================================="
generateConstants("COLOR_", ["RED", "GREEN", "BLUE", "YELLOW"])

echo ""
echo "# =========================================="
echo "# Exemplo 2: Gerando Procedures"
echo "# =========================================="
generateProcs(["calculateSum", "calculateDifference", "calculateProduct"], returnType = "float")

echo ""
echo "# =========================================="
echo "# Exemplo 3: Gerando Campos de Objeto"
echo "# =========================================="
echo "type"
echo "  Person = object"
generateObjectFields(["name", "age", "email", "address"], fieldType = "string")

echo ""
echo "# =========================================="
echo "# Exemplo 4: Gerando Casos de Teste"
echo "# =========================================="
generateTestCases(["addition", "subtraction", "multiplication", "division"])

echo ""
echo "# =========================================="
echo "# Exemplo 5: Usando Macro para Enum"
echo "# =========================================="
# Nota: Em uso real, você usaria assim:
# generateEnum Status, [ident"Active", ident"Inactive", ident"Pending"]
echo "# Enum gerado via macro (exemplo comentado):"
echo "# type"
echo "#   Status = enum"
echo "#     Active, Inactive, Pending"

echo ""
echo "# =========================================="
echo "# Template para loops customizados"
echo "# =========================================="
let numbers = @[1, 2, 3, 4, 5]
echo "Iterando sobre números:"
repeatOps(numbers):
  echo "  Item: ", item, " -> Dobro: ", item * 2

echo ""
echo "# =========================================="
echo "# Fim do Template"
echo "# =========================================="
