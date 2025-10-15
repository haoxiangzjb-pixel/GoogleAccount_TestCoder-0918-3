<?php
// nWNXvNXtBz.php
// Простой скрипт PHP для обработки формы

// Проверяем, был ли запрос отправлен методом POST
if ($_SERVER["REQUEST_METHOD"] == "POST") {
    // Пример обработки данных формы
    // Предположим, форма имеет поля 'name' и 'email'
    $name = htmlspecialchars($_POST['name'] ?? '');
    $email = htmlspecialchars($_POST['email'] ?? '');

    // Простой вывод полученных данных
    echo "<h1>Спасибо, $name!</h1>";
    echo "<p>Ваш email: $email</p>";

    // Здесь можно добавить логику для сохранения данных в файл или базу данных
    // Например, $data = "$name,$email\n"; file_put_contents('form_data.txt', $data, FILE_APPEND);
} else {
    // Если это не POST-запрос, можно вывести сообщение или перенаправить
    echo "<p>Данные формы не отправлены.</p>";
}
?>