<?php
/**
 * Function to validate an email address
 * @param string $email The email address to validate
 * @return bool True if the email is valid, false otherwise
 */
function validateEmail($email) {
    // First, check if the email has a valid format using filter_var
    if (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
        return false;
    }
    
    // Additional check for length (email addresses shouldn't be too long)
    if (strlen($email) > 254) {
        return false;
    }
    
    // Check for valid domain
    $domain = explode('@', $email)[1];
    if (!checkdnsrr($domain, 'MX') && !checkdnsrr($domain, 'A')) {
        return false;
    }
    
    return true;
}

// Example usage:
// echo validateEmail('test@example.com') ? 'Valid' : 'Invalid';
?>