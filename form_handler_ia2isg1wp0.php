<?php
// PHP script to handle form processing
// This script demonstrates form processing with validation and data saving

// Set content type to HTML
header('Content-Type: text/html; charset=utf-8');

// Define form fields
$fields = ['name', 'email', 'message'];
$errors = [];
$data = [];

// Process form submission
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    // Validate and sanitize input data
    foreach ($fields as $field) {
        if (isset($_POST[$field])) {
            $value = trim($_POST[$field]);
            
            // Basic validation
            switch ($field) {
                case 'name':
                    if (empty($value)) {
                        $errors[] = 'Name is required';
                    } elseif (strlen($value) < 2) {
                        $errors[] = 'Name must be at least 2 characters';
                    } else {
                        $data[$field] = htmlspecialchars($value, ENT_QUOTES, 'UTF-8');
                    }
                    break;
                    
                case 'email':
                    if (empty($value)) {
                        $errors[] = 'Email is required';
                    } elseif (!filter_var($value, FILTER_VALIDATE_EMAIL)) {
                        $errors[] = 'Invalid email format';
                    } else {
                        $data[$field] = htmlspecialchars($value, ENT_QUOTES, 'UTF-8');
                    }
                    break;
                    
                case 'message':
                    if (empty($value)) {
                        $errors[] = 'Message is required';
                    } else {
                        $data[$field] = htmlspecialchars($value, ENT_QUOTES, 'UTF-8');
                    }
                    break;
            }
        } else {
            if ($field === 'name' || $field === 'email') { // Required fields
                $errors[] = ucfirst($field) . ' is required';
            } else {
                $data[$field] = '';
            }
        }
    }
    
    // If no errors, process the data
    if (empty($errors)) {
        // Save to file (in a real application, you might save to database)
        $filename = 'form_submissions_' . date('Y-m-d') . '.txt';
        $log_entry = date('Y-m-d H:i:s') . " - Name: " . $data['name'] . ", Email: " . $data['email'] . ", Message: " . $data['message'] . "\n";
        
        file_put_contents($filename, $log_entry, FILE_APPEND | LOCK_EX);
        
        // Show success message
        echo "<!DOCTYPE html>
<html>
<head>
    <title>Form Submitted</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 40px; background-color: #f5f5f5; }
        .success { background-color: #d4edda; color: #155724; padding: 15px; border-radius: 5px; border: 1px solid #c3e6cb; }
    </style>
</head>
<body>
    <div class='success'>
        <h2>Form Submitted Successfully!</h2>
        <p>Thank you, <strong>" . $data['name'] . "</strong>, for your message. We'll get back to you at <strong>" . $data['email'] . "</strong>.</p>
        <p>Your message: <em>" . $data['message'] . "</em></p>
        <p><a href='".$_SERVER['PHP_SELF']."'>Submit another form</a></p>
    </div>
</body>
</html>";
        exit;
    }
}

// If there are errors or form hasn't been submitted, show the form
?>
<!DOCTYPE html>
<html>
<head>
    <title>Form Handler Example</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 40px; background-color: #f5f5f5; }
        .form-container { max-width: 500px; margin: 0 auto; background: white; padding: 20px; border-radius: 8px; box-shadow: 0 2px 10px rgba(0,0,0,0.1); }
        .form-group { margin-bottom: 15px; }
        label { display: block; margin-bottom: 5px; font-weight: bold; }
        input, textarea { width: 100%; padding: 8px; border: 1px solid #ddd; border-radius: 4px; box-sizing: border-box; }
        textarea { height: 100px; }
        .btn { background-color: #007cba; color: white; padding: 10px 20px; border: none; border-radius: 4px; cursor: pointer; }
        .btn:hover { background-color: #005a87; }
        .error { color: #dc3545; margin-bottom: 15px; padding: 10px; background-color: #f8d7da; border: 1px solid #f5c6cb; border-radius: 4px; }
    </style>
</head>
<body>
    <div class='form-container'>
        <h2>Contact Form</h2>
        
        <?php if (!empty($errors)): ?>
            <div class='error'>
                <p><strong>Please correct the following errors:</strong></p>
                <ul>
                    <?php foreach ($errors as $error): ?>
                        <li><?php echo $error; ?></li>
                    <?php endforeach; ?>
                </ul>
            </div>
        <?php endif; ?>
        
        <form method='post' action='<?php echo $_SERVER['PHP_SELF']; ?>'>
            <div class='form-group'>
                <label for='name'>Name *</label>
                <input type='text' id='name' name='name' value='<?php echo isset($data['name']) ? $data['name'] : ''; ?>' required>
            </div>
            
            <div class='form-group'>
                <label for='email'>Email *</label>
                <input type='email' id='email' name='email' value='<?php echo isset($data['email']) ? $data['email'] : ''; ?>' required>
            </div>
            
            <div class='form-group'>
                <label for='message'>Message</label>
                <textarea id='message' name='message'><?php echo isset($data['message']) ? $data['message'] : ''; ?></textarea>
            </div>
            
            <button type='submit' class='btn'>Submit</button>
        </form>
    </div>
</body>
</html>