# Template em Nim para gerar código repetitivo
# Este arquivo contém templates e macros para automatizar a geração de código boilerplate

import strutils, sequtils

# ============================================================================
# Template 1: Gerar múltiplas constantes com valores incrementais
# ============================================================================
template generateConstants(prefix: string, startValue: int, count: int, body: untyped): untyped =
  ## Gera 'count' constantes com o prefixo especificado e valores começando em startValue
  ## Exemplo de uso:
  ##   generateConstants("MSG_", 1, 5):
  ##     echo "Constante $" & $i
  for i in 0..<count:
    let name = prefix & $(startValue + i)
    let value = startValue + i
    body

# ============================================================================
# Template 2: Gerar procedures similares com diferentes tipos
# ============================================================================
template generateProcs(types: varargs[type], procName: string, body: untyped): untyped =
  ## Gera procedures para cada tipo especificado
  ## Exemplo:
  ##   generateProcs([int, float, string], "process"):
  ##     discard
  for t in types:
    when t is int:
      proc `procName`Int(x: int): int = body
    elif t is float:
      proc `procName`Float(x: float): float = body
    elif t is string:
      proc `procName`String(x: string): string = body

# ============================================================================
# Template 3: Gerar campos para objetos/structs
# ============================================================================
template generateObjectFields(fieldNames: varargs[string], fieldType: type, body: untyped): untyped =
  ## Gera declarações de campos para um objeto
  ## Nota: Este é um exemplo conceitual - em Nim real, você usaria macros para isso
  for fieldName in fieldNames:
    echo "  " & fieldName & ": " & $fieldType

# ============================================================================
# Macro 4: Gerar enum automaticamente
# ============================================================================
macro generateEnum(enumName: untyped, items: varargs[untyped]): untyped =
  ## Gera um enum com os itens especificados
  ## Exemplo:
  ##   generateEnum(Color, Red, Green, Blue)
  result = nnkEnumTy.newTree()
  for item in items:
    result.add(item)

# ============================================================================
# Template 5: Gerar testes repetitivos
# ============================================================================
template generateTestCases(testNames: varargs[string], body: untyped): untyped =
  ## Gera múltiplos casos de teste com estrutura similar
  ## Exemplo:
  ##   generateTestCases(["testAdd", "testSub", "testMul"]):
  ##     echo "Executando teste"
  for testName in testNames:
    echo "suite \"" & testName & "\":"
    echo "  test \"" & testName & " works\":"
    body

# ============================================================================
# Template 6: Gerar funções de conversão entre tipos
# ============================================================================
template generateConverters(fromTypes: varargs[type], toType: type, converterPrefix: string): untyped =
  ## Gera funções de conversão de vários tipos para um tipo alvo
  for fromType in fromTypes:
    when fromType is int:
      proc `converterPrefix`FromInt(x: int): toType = toType(x)
    elif fromType is float:
      proc `converterPrefix`FromFloat(x: float): toType = toType(x)
    elif fromType is string:
      proc `converterPrefix`FromString(x: string): toType = parseFloat(x)

# ============================================================================
# Template 7: Gerar operações matemáticas repetitivas
# ============================================================================
template repeatOps(operations: varargs[string], operandType: type, resultType: type): untyped =
  ## Gera procedures para operações matemáticas comuns
  for op in operations:
    when op == "add":
      proc addOp(a, b: operandType): resultType = a + b
    elif op == "sub":
      proc subOp(a, b: operandType): resultType = a - b
    elif op == "mul":
      proc mulOp(a, b: operandType): resultType = a * b
    elif op == "div":
      proc divOp(a, b: operandType): resultType = a / b

# ============================================================================
# EXEMPLOS DE USO
# ============================================================================

when isMainModule:
  echo "=== Exemplo 1: Gerar Constantes ==="
  generateConstants("ERROR_CODE_", 100, 5):
    echo "Gerada constante: " & name & " = " & $value

  echo "\n=== Exemplo 2: Gerar Campos de Objeto ==="
  generateObjectFields(["name", "age", "email"], string):
    discard

  echo "\n=== Exemplo 3: Gerar Enum (via macro) ==="
  # Note: A macro precisa ser usada em tempo de compilação
  # generateEnum(Status, Active, Inactive, Pending)

  echo "\n=== Exemplo 4: Gerar Casos de Teste ==="
  generateTestCases(["testLogin", "testLogout", "testRegister"]):
    echo "    # Corpo do teste aqui"

  echo "\n=== Exemplo 5: Operações Repetitivas ==="
  repeatOps(["add", "sub", "mul"], int, int)
  echo "Functions generated: addOp, subOp, mulOp"

  echo "\n=== Demonstração de Uso Real ==="
  # Definindo um enum manualmente para demonstração
  type Status = enum
    Active, Inactive, Pending
  
  let statuses = [Active, Inactive, Pending]
  for status in statuses:
    echo "Status: " & $status
