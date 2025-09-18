import openpyxl
from openpyxl import Workbook
import uuid
import os

# Создание нового Excel-файла
wb = Workbook()
ws = wb.active

# Создание случайного имени файла
filename = f"/workspace/SumCellsFunction_{uuid.uuid4().hex[:8]}.xlsx"

# Создадим простую таблицу с примером данных
ws['A1'] = 'Значения'
ws['B1'] = 'Сумма (встроенная функция)'
ws['C1'] = 'Пример использования VBA функции'
ws['A2'] = 10
ws['A3'] = 20
ws['A4'] = 30
ws['B2'] = '=SUM(A2:A4)'  # Используем встроенную функцию SUM для демонстрации

# Сохраняем книгу
wb.save(filename)

print(f"Файл Excel создан: {filename}")
print("Примечание: VBA-функция не может быть интегрирована в файл в этой среде.")
print("VBA-функция сохранена в отдельном файле: /workspace/SumCellsFunction.vba")
print("Инструкции по добавлению VBA-функции в Excel:")
print("1. Откройте созданный файл Excel")
print("2. Нажмите Alt + F11 для открытия редактора VBA")
print("3. В меню выберите Insert -> Module")
print("4. Скопируйте и вставьте код из файла SumCellsFunction.vba")
print("5. Сохраните файл как книгу с поддержкой макросов (.xlsm)")