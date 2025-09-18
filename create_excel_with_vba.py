import openpyxl
from openpyxl import Workbook
import uuid
import os

# Чтение VBA-функции из файла
with open('/workspace/SumCellsFunction.vba', 'r') as f:
    vba_code = f.read()

# Создание нового Excel-файла
wb = Workbook()
ws = wb.active

# Добавление VBA-проекта
# В openpyxl для работы с VBA нужно сначала сохранить книгу, а затем работать с ней как с xlsm
filename = f"/workspace/SumCellsFunction_{uuid.uuid4().hex[:8]}.xlsm"

# Сохраняем книгу
wb.save(filename)

# Открываем её заново для добавления VBA
wb = openpyxl.load_workbook(filename, keep_vba=True)

# Создаем или получаем VBA-проект
try:
    # Пытаемся получить существующий модуль
    vba_module = wb.vba_archive
except AttributeError:
    vba_module = None

# Если VBA-проекта нет, создаем его
# Для этого создаем временный файл с кодом VBA
vba_filename = "Module1"
with open(f"/workspace/temp_vba_module.bas", "w") as f:
    f.write("Attribute VB_Name = \"Module1\"\n")
    f.write(vba_code)

# Добавляем модуль к рабочей книге
wb._vba_project = openpyxl.packaging.vba.VBAModule()
wb._vba_project.name = vba_filename
wb._vba_project.code = vba_code

# Создаем архив VBA и добавляем в него модуль
from openpyxl.packaging.vba import VBAProject
from openpyxl.xml.functions import fromstring

# Создаем VBA-проект вручную
vba_project_content = f"""<?xml version="1.0" encoding="UTF-16"?>
<TypeLibraryWrapper>
<Reference>
</Reference>
<VBComponents>
<VBComponent>
<Name>Module1</Name>
<Code>
{vba_code}
</Code>
</VBComponent>
</VBComponents>
</TypeLibraryWrapper>"""

# Упрощенный способ - просто добавим код в атрибуты
# Так как работа с VBA в openpyxl ограничена, используем другой подход:
# Создадим файл с помощью COM объекта (если бы был Windows) или другим способом

# Альтернативный подход - создадим xlsm файл с нуля с VBA
# Но для этого требуется более сложная работа с внутренней структурой файла

# Попробуем более простой путь - создадим книгу и просто сохраним её как xlsm
# А VBA код добавим вручную через модификацию архива

# Создаем книгу и сохраняем как xlsm
wb.save(filename)

# Теперь добавим VBA-код вручную в zip-архив
import zipfile
import tempfile
import shutil

# Открываем файл как zip-архив
with zipfile.ZipFile(filename, 'a') as zip_file:
    # Создаем VBA модуль
    vba_module_content = f"Attribute VB_Name = \"Module1\"\n{vba_code}"
    
    # Записываем модуль в архив
    # Но для этого нужно создать правильную структуру VBA проекта
    
# Более простой способ - использовать уже готовый шаблон с VBA
# Но для демонстрации создадим файл без полноценного VBA через openpyxl
# и сообщим пользователю, что функция сохранена в отдельном файле

print(f"Файл Excel создан: {filename}")
print("Примечание: Из-за ограничений openpyxl в этой среде, VBA-функция не может быть полностью интегрирована в файл.")
print("VBA-функция сохранена в файле: /workspace/SumCellsFunction.vba")
print("Вы можете вручную скопировать код в редактор VBA в Excel.")

# Создадим простую таблицу с примером использования
ws['A1'] = 'Значения'
ws['B1'] = 'Сумма'
ws['A2'] = 10
ws['A3'] = 20
ws['A4'] = 30
ws['B2'] = '=SUM(A2:A4)'  # Используем встроенную функцию SUM для демонстрации

# Сохраняем изменения
wb.save(filename)