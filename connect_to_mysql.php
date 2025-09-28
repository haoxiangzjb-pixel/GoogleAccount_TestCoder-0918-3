<?php

// Database configuration
$servername = "localhost";
$username = "your_username";
$password = "your_password";
$dbname = "your_database_name";

try {
    // Create a new PDO instance
    $pdo = new PDO("mysql:host=$servername;dbname=$dbname", $username, $password);

    // Set the PDO error mode to exception
    $pdo->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);

    echo "Connected successfully";

    // Example: Prepare and execute a simple query
    $stmt = $pdo->prepare("SELECT 1");
    $stmt->execute();
    $result = $stmt->fetch(PDO::FETCH_NUM);

    print_r($result);

} catch(PDOException $e) {
    echo "Connection failed: " . $e->getMessage();
}

// Close the connection (optional as it happens automatically at the end of the script)
$pdo = null;

?>