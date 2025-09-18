#!/bin/bash

# Generate a random filename
RANDOM_FILENAME="test_$(openssl rand -hex 5).py"

# Copy the selenium test to the random filename
cp /workspace/selenium_google_test.py "/workspace/${RANDOM_FILENAME}"

echo "Selenium test copied to: ${RANDOM_FILENAME}"