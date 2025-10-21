<?php
/**
 * Form Processing Script
 * Handles form submissions with validation and sanitization
 */

// Function to sanitize input data
function sanitizeInput($data) {
    $data = trim($data);
    $data = stripslashes($data);
    $data = htmlspecialchars($data);
    return $data;
}

// Check if the request method is POST
if ($_SERVER["REQUEST_METHOD"] == "POST") {
    // Initialize variables for form data
    $name = $email = $message = "";
    $nameErr = $emailErr = $messageErr = "";
    $isValid = true;

    // Process name field
    if (empty($_POST["name"])) {
        $nameErr = "Name is required";
        $isValid = false;
    } else {
        $name = sanitizeInput($_POST["name"]);
        // Check if name only contains letters and whitespace
        if (!preg_match("/^[a-zA-Z-' ]*$/", $name)) {
            $nameErr = "Only letters and white space allowed";
            $isValid = false;
        }
    }

    // Process email field
    if (empty($_POST["email"])) {
        $emailErr = "Email is required";
        $isValid = false;
    } else {
        $email = sanitizeInput($_POST["email"]);
        // Check if email address is well-formed
        if (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
            $emailErr = "Invalid email format";
            $isValid = false;
        }
    }

    // Process message field
    if (empty($_POST["message"])) {
        $messageErr = "Message is required";
        $isValid = false;
    } else {
        $message = sanitizeInput($_POST["message"]);
    }

    // If all validations pass, process the form data
    if ($isValid) {
        // Here you would typically save to database, send email, etc.
        // For this example, we'll just return a success response
        $response = array(
            'status' => 'success',
            'message' => 'Form submitted successfully!',
            'data' => array(
                'name' => $name,
                'email' => $email,
                'message' => $message
            )
        );
        
        // In a real application, you might save to a database
        // $sql = "INSERT INTO form_submissions (name, email, message) VALUES (?, ?, ?)";
        
        echo json_encode($response);
    } else {
        // Return error response
        $response = array(
            'status' => 'error',
            'errors' => array(
                'nameErr' => $nameErr,
                'emailErr' => $emailErr,
                'messageErr' => $messageErr
            )
        );
        
        echo json_encode($response);
    }
} else {
    // If not a POST request, display the form
    ?>
    <!DOCTYPE html>
    <html lang="en">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Form Handler Example</title>
        <style>
            body { font-family: Arial, sans-serif; max-width: 600px; margin: 50px auto; padding: 20px; }
            .form-group { margin-bottom: 15px; }
            label { display: block; margin-bottom: 5px; font-weight: bold; }
            input, textarea { width: 100%; padding: 8px; border: 1px solid #ccc; border-radius: 4px; }
            .error { color: red; font-size: 0.9em; }
            .submit-btn { background-color: #4CAF50; color: white; padding: 10px 20px; border: none; border-radius: 4px; cursor: pointer; }
            .submit-btn:hover { background-color: #45a049; }
        </style>
    </head>
    <body>
        <h2>Contact Form</h2>
        <form method="post" action="<?php echo htmlspecialchars($_SERVER["PHP_SELF"]); ?>">
            <div class="form-group">
                <label for="name">Name:</label>
                <input type="text" id="name" name="name" value="<?php echo isset($_POST['name']) ? $name : ''; ?>">
                <span class="error"><?php echo $nameErr; ?></span>
            </div>
            
            <div class="form-group">
                <label for="email">Email:</label>
                <input type="email" id="email" name="email" value="<?php echo isset($_POST['email']) ? $email : ''; ?>">
                <span class="error"><?php echo $emailErr; ?></span>
            </div>
            
            <div class="form-group">
                <label for="message">Message:</label>
                <textarea id="message" name="message" rows="5" cols="40"><?php echo isset($_POST['message']) ? $message : ''; ?></textarea>
                <span class="error"><?php echo $messageErr; ?></span>
            </div>
            
            <button type="submit" class="submit-btn">Submit</button>
        </form>
    </body>
    </html>
    <?php
}
?>