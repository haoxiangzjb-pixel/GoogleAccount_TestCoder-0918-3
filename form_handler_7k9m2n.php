<?php
// Проверяем, был ли запрос методом POST
if ($_SERVER['REQUEST_METHOD'] == 'POST') {
    // Извлекаем и sanitize данные из формы
    $name = htmlspecialchars($_POST['name'] ?? '');
    $email = htmlspecialchars($_POST['email'] ?? '');

    // Простая проверка (можно расширить)
    if (!empty($name) && !empty($email)) {
        echo "Спасибо, $name! Ваши данные (Email: $email) успешно получены.";
    } else {
        echo "Пожалуйста, заполните все поля формы.";
    }
} else {
    echo "Данные формы не были отправлены методом POST.";
}
?>