<?php
// Проверяем, был ли запрос методом POST
if ($_SERVER["REQUEST_METHOD"] == "POST") {
    // Получаем и sanitize данные из формы
    $name = htmlspecialchars($_POST["name"] ?? '');
    $email = htmlspecialchars($_POST["email"] ?? '');

    // Простая проверка на заполнение обязательных полей
    if (empty($name) || empty($email)) {
        die("Ошибка: Имя и Email обязательны для заполнения.");
    }

    // Имя файла для сохранения данных
    $filename = "form_data.txt";

    // Открываем файл для добавления данных (или создаем его)
    $file = fopen($filename, "a");

    // Проверяем, удалось ли открыть файл
    if ($file === false) {
        die("Ошибка: Не удалось открыть файл для записи ($filename).");
    }

    // Подготавливаем строку данных
    $data = date('Y-m-d H:i:s') . " | Имя: " . $name . " | Email: " . $email . "\n";

    // Записываем данные в файл
    fwrite($file, $data);

    // Закрываем файл
    fclose($file);

    // Возвращаем успешный ответ
    echo "Данные успешно сохранены!";
} else {
    // Если запрос не POST, возвращаем ошибку
    http_response_code(405);
    echo "Ошибка: Метод запроса не разрешен.";
}
?>