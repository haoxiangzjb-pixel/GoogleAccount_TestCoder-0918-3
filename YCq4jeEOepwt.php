<?php
// Простой скрипт PHP для обработки формы
// Предположим, форма использует метод POST и отправляет поля 'name' и 'email'

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    // Получаем данные из формы
    $name = $_POST['name'] ?? '';
    $email = $_POST['email'] ?? '';

    // Простая валидация
    if (empty($name) || empty($email)) {
        http_response_code(400);
        echo "Имя и email обязательны.";
        exit;
    }

    if (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
        http_response_code(400);
        echo "Неверный формат email.";
        exit;
    }

    // Здесь можно добавить логику сохранения данных, например, в файл или базу данных.
    // Для примера, просто выводим полученные данные.
    echo "Данные успешно получены от: " . htmlspecialchars($name) . " (" . htmlspecialchars($email) . ")";

} else {
    // Если метод не POST, выводим пример HTML-формы
    ?>
    <html>
    <body>
        <form method="post">
            <label for="name">Имя:</label><br>
            <input type="text" id="name" name="name"><br>
            <label for="email">Email:</label><br>
            <input type="text" id="email" name="email"><br><br>
            <input type="submit" value="Отправить">
        </form>
    </body>
    </html>
    <?php
}
?>