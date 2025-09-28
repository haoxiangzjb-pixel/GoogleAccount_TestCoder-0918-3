<?php
// Обработка формы и сохранение в файл со случайным именем

// Проверяем, была ли форма отправлена методом POST
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    // Собираем данные из формы
    $formData = [];
    foreach ($_POST as $key => $value) {
        // Экранируем HTML-символы для безопасности
        $formData[$key] = htmlspecialchars($value, ENT_QUOTES, 'UTF-8');
    }

    // Генерируем случайное имя файла
    // Используем uniqid() для создания уникального префикса и добавляем расширение .txt
    $randomFileName = uniqid('form_data_', true) . '.txt';

    // Определяем путь для сохранения файла
    $filePath = __DIR__ . '/' . $randomFileName;

    // Преобразуем ассоциативный массив в строку для сохранения
    $dataString = print_r($formData, true);

    // Сохраняем данные в файл
    $result = file_put_contents($filePath, $dataString);

    // Проверяем результат сохранения
    if ($result !== false) {
        echo "Данные формы успешно сохранены в файл: " . $randomFileName;
    } else {
        echo "Произошла ошибка при сохранении данных.";
    }
} else {
    // Если форма не была отправлена, выводим сообщение
    echo "Данные формы не были отправлены методом POST.";
}
?>