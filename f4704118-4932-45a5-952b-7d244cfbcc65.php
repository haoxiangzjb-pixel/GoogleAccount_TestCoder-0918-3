<?php
// Простой обработчик формы
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    // Проверяем, пришли ли данные
    if (isset($_POST['name']) && isset($_POST['email'])) {
        $name = htmlspecialchars($_POST['name']);
        $email = htmlspecialchars($_POST['email']);

        // Выводим обработанные данные
        echo "Привет, $name! Ваш email: $email";
    } else {
        echo "Ошибка: Не все поля заполнены.";
    }
} else {
    // Если запрос не POST, выводим простую форму для тестирования
    echo '
    <form method="post">
        Имя: <input type="text" name="name" required><br>
        Email: <input type="email" name="email" required><br>
        <input type="submit" value="Отправить">
    </form>
    ';
}
?>