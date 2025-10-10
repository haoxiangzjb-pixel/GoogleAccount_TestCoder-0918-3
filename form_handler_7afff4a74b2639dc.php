<?php
// Простой скрипт для обработки формы и сохранения данных в файл
// Предположим, форма отправляет POST-данные с полями 'name' и 'email'

// Указываем путь к файлу для сохранения данных
$data_file = 'form_data.txt';

// Проверяем, была ли форма отправлена методом POST
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    // Получаем и sanitize данные из формы
    $name = isset($_POST['name']) ? trim($_POST['name']) : '';
    $email = isset($_POST['email']) ? trim($_POST['email']) : '';

    // Простая проверка на заполненность
    if (!empty($name) && !empty($email)) {
        // Формируем строку для записи
        $entry = date('Y-m-d H:i:s') . " - Name: " . $name . ", Email: " . $email . "\n";

        // Пытаемся открыть файл для дозаписи и записать данные
        if (file_put_contents($data_file, $entry, FILE_APPEND | LOCK_EX)) {
            echo "Данные успешно сохранены.";
        } else {
            echo "Ошибка при сохранении данных.";
        }
    } else {
        echo "Пожалуйста, заполните все поля формы.";
    }
} else {
    // Если запрос не POST, выводим простую форму для тестирования
    echo '<html><body>
          <form method="post" action="">
          Имя: <input type="text" name="name" required><br>
          Email: <input type="email" name="email" required><br>
          <input type="submit" value="Отправить">
          </form>
          </body></html>';
}
?>