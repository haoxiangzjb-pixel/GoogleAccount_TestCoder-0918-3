import std/[macros, random, times, strformat]

# 定义一个宏，用于生成重复代码
macro generateRepeatedCode(count: static[int], code: untyped): untyped =
  ## 生成重复代码的宏
  result = newNimNode(nnkStmtList)
  
  for i in 1..count:
    let repeatedStmt = code.copyNimTree()
    result.add repeatedStmt

# 使用宏生成重复代码
proc main() =
  echo "生成重复代码示例"
  
  # 使用宏生成重复的打印语句
  generateRepeatedCode(5):
    echo "这是重复的代码行"
  
  # 使用宏生成重复的变量声明 - 使用唯一变量名
  block:
    var counter = 0
    for i in 1..3:
      let x = rand(100)
      echo "随机数", i, ": ", x

# 另一个宏：生成重复的函数定义
macro generateRepeatedFunctions(count: static[int], funcNamePrefix: static[string]): untyped =
  result = newNimNode(nnkStmtList)
  
  for i in 1..count:
    let funcName = ident(fmt"{funcNamePrefix}{i}")
    let funcDef = newProc(
      name = funcName,
      body = newStmtList(
        newCall("echo", newStrLitNode(fmt"调用函数 {funcNamePrefix}{i}"))
      )
    )
    result.add funcDef

# 生成重复的函数
generateRepeatedFunctions(4, "testFunc")

proc saveGeneratedCodeToFile() =
  ## 生成代码并保存到随机命名的.nim文件
  
  # 生成当前时间戳作为文件名的一部分
  let timestamp = $(getTime().toUnix())
  let randomPart = rand(9999)
  let filename = fmt"generated_code_{timestamp}_{randomPart}.nim"
  
  var fileContent = ""
  fileContent.add "# 自动生成的重复代码文件\n"
  fileContent.add "# 生成时间: " & $now() & "\n\n"
  
  # 添加一些生成的重复代码到内容中
  fileContent.add "proc exampleRepeatedCode() =\n"
  for i in 1..10:
    fileContent.add "  echo \"重复代码行 " & $i & "\"\n"
  
  fileContent.add "\n# 重复的变量定义\n"
  for i in 1..5:
    fileContent.add "let var" & $i & " = \"变量" & $i & "\"\n"
  
  writeFile(filename, fileContent)
  echo "生成的代码已保存到: ", filename

when isMainModule:
  main()
  
  # 调用生成并保存代码的函数
  saveGeneratedCodeToFile()
  
  # 调用生成的函数
  testFunc1()
  testFunc2()
  testFunc3()
  testFunc4()