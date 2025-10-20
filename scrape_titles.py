#!/usr/bin/env python3
"""
A Python script to scrape page titles from URLs using BeautifulSoup
"""

import requests
from bs4 import BeautifulSoup
import random
import string

def scrape_page_title(url):
    """
    Scrape the title from a given URL
    
    Args:
        url (str): The URL to scrape
        
    Returns:
        str: The title of the page or an error message
    """
    try:
        # Send GET request to the URL
        headers = {
            'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36'
        }
        response = requests.get(url, headers=headers)
        response.raise_for_status()  # Raise an exception for bad status codes
        
        # Parse the HTML content
        soup = BeautifulSoup(response.content, 'html.parser')
        
        # Find the title tag
        title_tag = soup.find('title')
        
        if title_tag:
            return title_tag.get_text().strip()
        else:
            return "No title found"
            
    except requests.exceptions.RequestException as e:
        return f"Error fetching URL: {e}"
    except Exception as e:
        return f"Error parsing page: {e}"

def generate_random_filename(extension=".py"):
    """
    Generate a random filename with the given extension
    
    Args:
        extension (str): The file extension to use
        
    Returns:
        str: A random filename
    """
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}{extension}"

def main():
    """
    Main function to demonstrate the scraping functionality
    """
    print("Page Title Scraper using BeautifulSoup")
    print("=" * 40)
    
    # Example URLs to scrape
    urls = [
        "https://httpbin.org/html",
        "https://example.com",
        "https://httpbin.org/robots.txt"  # This might not have a title
    ]
    
    # Dictionary to store the results
    results = {}
    
    for url in urls:
        print(f"Scraping: {url}")
        title = scrape_page_title(url)
        print(f"Title: {title}")
        results[url] = title
        print("-" * 30)
    
    # Generate a random filename with .py extension as requested
    random_filename = generate_random_filename(".py")
    
    # Save the results to the randomly named .py file
    with open(random_filename, 'w', encoding='utf-8') as f:
        f.write("# Scraped page titles\n")
        f.write("page_titles = {\n")
        for url, title in results.items():
            f.write(f"    '{url}': '{title}',\n")
        f.write("}\n")
    
    print(f"Results saved to: {random_filename}")

if __name__ == "__main__":
    main()