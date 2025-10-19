<?php
// Обработка формы при отправке методом POST
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    // Пример обработки данных формы
    $name = isset($_POST['name']) ? htmlspecialchars($_POST['name']) : '';
    $email = isset($_POST['email']) ? htmlspecialchars($_POST['email']) : '';
    
    // Простая проверка заполнения полей
    if (!empty($name) && !empty($email)) {
        // Здесь можно добавить логику сохранения данных или отправки письма
        echo "Спасибо, $name! Ваши данные получены.";
    } else {
        echo "Пожалуйста, заполните все поля формы.";
    }
} else {
    // Если форма не отправлена, можно отобразить саму форму
    echo '
    <form method="post" action="">
        <label for="name">Имя:</label><br>
        <input type="text" id="name" name="name"><br><br>
        
        <label for="email">Email:</label><br>
        <input type="email" id="email" name="email"><br><br>
        
        <input type="submit" value="Отправить">
    </form>
    ';
}
?>