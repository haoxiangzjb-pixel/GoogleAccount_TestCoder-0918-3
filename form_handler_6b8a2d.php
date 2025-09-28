<?php
// Обработка формы и сохранение данных в файл
if ($_SERVER["REQUEST_METHOD"] == "POST") {
    // Собираем данные из формы
    $name = $_POST["name"] ?? "Не указано";
    $email = $_POST["email"] ?? "Не указано";

    // Подготовим строку для записи
    $data = date('Y-m-d H:i:s') . " - Имя: " . $name . ", Email: " . $email . "\n";

    // Генерируем случайное имя файла
    $random_filename = 'form_data_' . uniqid() . '.txt';

    // Открываем файл для записи (или создаем новый)
    $file = fopen($random_filename, "a");

    // Записываем данные
    if ($file) {
        fwrite($file, $data);
        fclose($file);
        echo "Данные успешно сохранены в файл: " . $random_filename;
    } else {
        echo "Ошибка при открытии файла.";
    }
} else {
    echo "Метод запроса не поддерживается.";
}
?>