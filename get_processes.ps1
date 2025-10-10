#!/usr/bin/env pwsh

# Генерация случайного имени файла для вывода
$outputFileName = "processes_" + (Get-Random -Maximum 10000) + ".csv"

# Получение списка процессов и экспорт в CSV
# Получение списка процессов и экспорт в CSV
Get-Process | Export-Csv -Path $outputFileName -NoTypeInformation
Write-Host \"Список процессов сохранен в файл: $outputFileName\"
