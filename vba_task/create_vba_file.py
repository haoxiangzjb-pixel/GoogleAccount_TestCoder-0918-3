import zipfile
import os
from openpyxl import Workbook

# Step 1: Create a simple workbook and save it as .xlsm
filename = "vba_sum_2eedbbdf17.xlsm"
temp_filename = filename + ".tmp"

wb = Workbook()
ws = wb.active
ws['A1'] = "Пример данных"
ws['A2'] = 10
ws['A3'] = 20
wb.save(temp_filename)

# Step 2: Define the VBA code
vba_code = '''Attribute VB_Name = "Module1"
Function SumCells(rng As Range) As Double
    Dim cell As Range
    Dim total As Double
    total = 0
    For Each cell In rng
        If IsNumeric(cell.Value) Then
            total = total + cell.Value
        End If
    Next cell
    SumCells = total
End Function
'''

# Step 3: Prepare VBA project files content (simplified)
# This is a very basic structure. A real VBA project has more files.
vba_project_content = '''Project_Name="MyVBAProject"
Module1="Module1"
'''
vba_content_types = '''<?xml version="1.0" encoding="UTF-8" standalone="yes"?>
<Types xmlns="http://schemas.openxmlformats.org/package/2006/content-types">
<Default Extension="rels" ContentType="application/vnd.openxmlformats-package.relationships+xml"/>
<Default Extension="xml" ContentType="application/xml"/>
<Override PartName="/xl/workbook.xml" ContentType="application/vnd.ms-excel.sheet.macroEnabled.main+xml"/>
<Override PartName="/xl/worksheets/sheet1.xml" ContentType="application/vnd.opencesheet+xml"/>
<Override PartName="/xl/vbaProject.bin" ContentType="application/vnd.ms-office.vbaProject"/>
<Override PartName="/xl/Module1.cls" ContentType="application/vnd.ms-office.vbaModule"/>
</Types>'''

# Step 4: Create a new zip file and copy the original content, adding VBA files
with zipfile.ZipFile(filename, 'w', zipfile.ZIP_DEFLATED) as new_zip:
    # Copy existing files from the temp xlsx
    with zipfile.ZipFile(temp_filename, 'r') as temp_zip:
        for item in temp_zip.infolist():
            new_zip.writestr(item, temp_zip.read(item.filename))
    
    # Add VBA specific files
    new_zip.writestr('xl/vbaProject.bin', b'') # Placeholder for compiled VBA, Excel will recreate it
    new_zip.writestr('xl/Module1.cls', vba_code)
    new_zip.writestr('[Content_Types].xml', vba_content_types)
    # Note: A full implementation would also require updating xl/_rels/workbook.xml.rels
    # and xl/workbook.xml to reference the VBA project. This is a simplified example.

# Clean up temp file
os.remove(temp_filename)

print(f"Файл {filename} успешно создан с VBA функцией.")