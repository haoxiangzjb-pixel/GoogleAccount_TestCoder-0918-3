import strutils, random, times, os

# Función para formatear un nombre completo
proc formatFullName(firstName, lastName: string): string =
  result = firstName.capitalizeAscii & " " & lastName.capitalizeAscii

# Generar un nombre de archivo aleatorio
proc generateRandomFileName(): string =
  let timestamp = int(epochTime()).toHex()
  let randomPart = rand(1000000).toHex()
  result = "formatted_name_" & timestamp & "_" & randomPart & ".txt"

# Programa principal
let fullName = formatFullName("juan", "perez")
let fileName = generateRandomFileName()

# Guardar el nombre formateado en el archivo
writeFile(fileName, fullName)
echo "Nombre formateado guardado en: ", fileName