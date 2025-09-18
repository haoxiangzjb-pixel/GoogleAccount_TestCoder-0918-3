<?php
// Проверяем, была ли форма отправлена методом POST
if ($_SERVER["REQUEST_METHOD"] == "POST") {
    // Собираем данные из формы
    $name = htmlspecialchars($_POST['name']);
    $email = htmlspecialchars($_POST['email']);
    
    // Выводим полученные данные
    echo "<h2>Данные формы:</h2>";
    echo "Имя: " . $name . "<br>";
    echo "Email: " . $email . "<br>";
} else {
    // Если форма не была отправлена, показываем форму
    echo '
    <form method="post" action="">
        <label for="name">Имя:</label><br>
        <input type="text" id="name" name="name" required><br><br>
        
        <label for="email">Email:</label><br>
        <input type="email" id="email" name="email" required><br><br>
        
        <input type="submit" value="Отправить">
    </form>
    ';
}
?>