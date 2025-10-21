.section .text
.global add_numbers

# Function: add_numbers
# Parameters: two integers in %rdi and %rsi
# Returns: sum in %rax
add_numbers:
    movq    %rdi, %rax    # Move first parameter to %rax
    addq    %rsi, %rax    # Add second parameter to %rax
    ret                   # Return with result in %rax

# Example usage function (optional)
.global _start
_start:
    # Example: add 5 and 7
    movq    $5, %rdi      # First number
    movq    $7, %rsi      # Second number
    call    add_numbers   # Call our function
    
    # Exit program with result in %rax
    movq    $60, %rdi     # sys_exit syscall number
    syscall               # Exit with return value as exit code