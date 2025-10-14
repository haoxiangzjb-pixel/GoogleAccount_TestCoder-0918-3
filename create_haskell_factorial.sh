#!/bin/bash

# Generate a random filename with .hs extension in the /workspace directory
random_filename=$(mktemp -p /workspace --suffix=.hs)

# Write the Haskell factorial function to the file
cat << 'EOF' > "$random_filename"
-- Function to compute the factorial of a number
factorial :: Integer -> Integer
factorial 0 = 1
factorial n = n * factorial (n - 1)

-- Example usage:
-- factorial 5
EOF

echo "Haskell factorial function written to $random_filename"