import random
import string
import os

def generate_random_filename(extension=".xml"):
  """Генерирует случайное имя файла с заданным расширением."""
  random_string = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
  return f"{random_string}{extension}"

def create_student_xml():
  """Создает XML-документ о студенте и сохраняет в файл со случайным именем."""
  student_info = {
      "first_name": "Иван",
      "last_name": "Петров",
      "age": 20,
      "student_id": "S123456"
  }

  xml_content = f"""<?xml version="1.0" encoding="UTF-8"?>
<Student>
  <FirstName>{student_info["first_name"]}</FirstName>
  <LastName>{student_info["last_name"]}</LastName>
  <Age>{student_info["age"]}</Age>
  <StudentID>{student_info["student_id"]}</StudentID>
</Student>
"""

  random_filename = generate_random_filename()
  full_path = os.path.join("/workspace", random_filename)

  with open(full_path, 'w', encoding='utf-8') as file:
    file.write(xml_content)

  print(f"XML-документ студента создан и сохранен в файл: {full_path}")

if __name__ == "__main__":
  create_student_xml()
