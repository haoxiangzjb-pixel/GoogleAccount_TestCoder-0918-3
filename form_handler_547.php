<?php
// form_handler_547.php: Простой скрипт PHP для обработки формы

// Проверяем, был ли запрос методом POST
if ($_SERVER["REQUEST_METHOD"] == "POST") {
    // Собираем данные из формы
    $name = $_POST["name"] ?? "Не указано";
    $email = $_POST["email"] ?? "Не указано";

    // Простая валидация (например, проверка на пустоту)
    if (empty($name) || empty($email)) {
        echo "Ошибка: Имя и Email обязательны для заполнения.";
    } else {
        // Здесь можно добавить код для сохранения данных в файл или базу данных
        // Пример: запись в файл
        $data = "Имя: " . $name . ", Email: " . $email . "\n";
        file_put_contents("form_data.txt", $data, FILE_APPEND | LOCK_EX);

        echo "Данные успешно отправлены! Имя: " . htmlspecialchars($name) . ", Email: " . htmlspecialchars($email);
    }
} else {
    // Если это не POST-запрос, выводим форму
    echo '
    <form method="post" action="">
        <label for="name">Имя:</label>
        <input type="text" id="name" name="name" required><br><br>
        
        <label for="email">Email:</label>
        <input type="email" id="email" name="email" required><br><br>
        
        <input type="submit" value="Отправить">
    </form>
    ';
}
?>