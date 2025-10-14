<?php
// Проверяем, была ли форма отправлена методом POST
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    // Получаем данные из формы
    $formData = $_POST;

    // Пример обработки данных: вывод на экран (в реальном приложении данные обычно сохраняются в базу данных или файл)
    echo "<h2>Полученные данные формы:</h2>";
    foreach ($formData as $key => $value) {
        // Экранируем HTML-символы для безопасности при выводе
        $safe_key = htmlspecialchars($key, ENT_QUOTES, 'UTF-8');
        $safe_value = htmlspecialchars($value, ENT_QUOTES, 'UTF-8');
        echo "<p><strong>$safe_key:</strong> $safe_value</p>";
    }
} else {
    // Если форма не была отправлена, можно вывести сообщение или перенаправить
    echo "<p>Данные формы не были отправлены методом POST.</p>";
}
?>