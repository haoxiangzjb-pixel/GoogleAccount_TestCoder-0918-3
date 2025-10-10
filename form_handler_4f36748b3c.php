<?php
// Обработка данных формы
if ($_SERVER["REQUEST_METHOD"] == "POST") {
    // Пример: получение данных из полей 'name' и 'email'
    $name = $_POST['name'] ?? '';
    $email = $_POST['email'] ?? '';

    // Простая валидация
    if (empty($name) || empty($email)) {
        echo "Имя и email обязательны.";
    } else {
        // Здесь можно добавить логику сохранения данных
        echo "Данные получены от: " . htmlspecialchars($name) . "<br>";
        echo "Email: " . htmlspecialchars($email) . "<br>";
    }
} else {
    // Если это не POST-запрос, показать форму
    echo '
    <form method="post">
        Имя: <input type="text" name="name" required><br><br>
        Email: <input type="email" name="email" required><br><br>
        <input type="submit" value="Отправить">
    </form>
    ';
}
?>