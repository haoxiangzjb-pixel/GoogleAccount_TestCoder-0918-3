<?php
/**
 * Form Processing Script
 * Handles form submission with validation and sanitization
 */

// Set content type
header('Content-Type: text/html; charset=utf-8');

// Define allowed methods
$allowed_methods = ['GET', 'POST'];
if (!in_array($_SERVER['REQUEST_METHOD'], $allowed_methods)) {
    http_response_code(405);
    die('Method not allowed');
}

// Function to sanitize input data
function sanitizeInput($data) {
    $data = trim($data);
    $data = stripslashes($data);
    $data = htmlspecialchars($data);
    return $data;
}

// Function to validate email
function validateEmail($email) {
    return filter_var($email, FILTER_VALIDATE_EMAIL);
}

// Function to validate required fields
function validateRequired($field, $fieldName) {
    if (empty($field)) {
        return $fieldName . ' is required';
    }
    return null;
}

// Process form if submitted via POST
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    // Collect and sanitize form data
    $name = isset($_POST['name']) ? sanitizeInput($_POST['name']) : '';
    $email = isset($_POST['email']) ? sanitizeInput($_POST['email']) : '';
    $message = isset($_POST['message']) ? sanitizeInput($_POST['message']) : '';
    
    // Validation errors array
    $errors = [];
    
    // Validate required fields
    if ($error = validateRequired($name, 'Name')) {
        $errors[] = $error;
    }
    
    if ($error = validateRequired($email, 'Email')) {
        $errors[] = $error;
    } elseif (!validateEmail($email)) {
        $errors[] = 'Invalid email format';
    }
    
    if ($error = validateRequired($message, 'Message')) {
        $errors[] = $error;
    }
    
    // If no errors, process the form
    if (empty($errors)) {
        // Here you could save to database, send email, etc.
        // For this example, we'll just display a success message
        
        echo "<!DOCTYPE html>
        <html lang='en'>
        <head>
            <meta charset='UTF-8'>
            <title>Form Submitted</title>
            <style>
                body { font-family: Arial, sans-serif; max-width: 600px; margin: 50px auto; padding: 20px; }
                .success { background-color: #d4edda; color: #155724; padding: 15px; border-radius: 5px; margin-bottom: 20px; }
                .data { background-color: #f8f9fa; padding: 15px; border-radius: 5px; margin-top: 20px; }
            </style>
        </head>
        <body>
            <div class='success'>
                <h2>Form Submitted Successfully!</h2>
                <p>Thank you for your submission, " . $name . ".</p>
            </div>
            
            <div class='data'>
                <h3>Submitted Data:</h3>
                <p><strong>Name:</strong> " . $name . "</p>
                <p><strong>Email:</strong> " . $email . "</p>
                <p><strong>Message:</strong> " . nl2br($message) . "</p>
            </div>
            
            <p><a href='".$_SERVER['PHP_SELF']."'>Submit another form</a></p>
        </body>
        </html>";
        
        // In a real application, you might save data to a file or database
        $log_entry = date('Y-m-d H:i:s') . " - Name: $name, Email: $email, Message: $message\n";
        file_put_contents('form_submissions.log', $log_entry, FILE_APPEND | LOCK_EX);
        
        exit();
    }
}

// If GET request or validation errors, show the form
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Contact Form</title>
    <style>
        body { font-family: Arial, sans-serif; max-width: 600px; margin: 50px auto; padding: 20px; }
        .form-group { margin-bottom: 15px; }
        label { display: block; margin-bottom: 5px; font-weight: bold; }
        input, textarea { width: 100%; padding: 8px; border: 1px solid #ccc; border-radius: 4px; box-sizing: border-box; }
        textarea { height: 120px; resize: vertical; }
        .submit-btn { background-color: #007cba; color: white; padding: 10px 20px; border: none; border-radius: 4px; cursor: pointer; }
        .submit-btn:hover { background-color: #005a87; }
        .error { color: #d32f2f; background-color: #ffebee; padding: 10px; border-radius: 4px; margin-bottom: 15px; }
    </style>
</head>
<body>
    <h1>Contact Form</h1>
    
    <?php
    // Display errors if any
    if (!empty($errors)) {
        echo '<div class="error"><strong>Please correct the following errors:</strong><ul>';
        foreach ($errors as $error) {
            echo '<li>' . $error . '</li>';
        }
        echo '</ul></div>';
    }
    ?>
    
    <form method="post" action="<?php echo $_SERVER['PHP_SELF']; ?>">
        <div class="form-group">
            <label for="name">Name *</label>
            <input type="text" id="name" name="name" value="<?php echo isset($name) ? $name : ''; ?>" required>
        </div>
        
        <div class="form-group">
            <label for="email">Email *</label>
            <input type="email" id="email" name="email" value="<?php echo isset($email) ? $email : ''; ?>" required>
        </div>
        
        <div class="form-group">
            <label for="message">Message *</label>
            <textarea id="message" name="message" required><?php echo isset($message) ? $message : ''; ?></textarea>
        </div>
        
        <button type="submit" class="submit-btn">Submit Form</button>
    </form>
</body>
</html>