<?php
// Обработка формы и сохранение данных в файл

// Указываем путь к файлу для сохранения данных
$logFile = 'form_submissions.txt';

// Проверяем, была ли форма отправлена методом POST
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    // Собираем данные из формы
    $formData = [];
    foreach ($_POST as $key => $value) {
        // Экранируем HTML-символы для безопасности
        $formData[$key] = htmlspecialchars($value, ENT_QUOTES, 'UTF-8');
    }

    // Формируем строку для записи в файл
    $entry = date('Y-m-d H:i:s') . " - " . print_r($formData, true) . "\n";

    // Открываем файл для дозаписи и записываем данные
    if (file_put_contents($logFile, $entry, FILE_APPEND | LOCK_EX)) {
        echo "Данные успешно сохранены в файл $logFile.";
    } else {
        echo "Ошибка при сохранении данных в файл.";
    }
} else {
    echo "Данные не были отправлены методом POST.";
}
?>