# Получить список всех процессов
$processes = Get-Process

# Сгенерировать случайное имя файла
$randomNumber = Get-Random -Maximum 10000
$fileName = "processes_$randomNumber.csv"

# Экспортировать список процессов в CSV-файл со случайным именем
$processes | Select-Object ProcessName, Id, CPU, WorkingSet | Export-Csv -Path $fileName -NoTypeInformation

Write-Output "Список процессов сохранен в файл: $fileName"