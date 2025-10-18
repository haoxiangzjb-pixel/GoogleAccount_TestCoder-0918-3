#!/usr/bin/env python3
"""
Web Scraper for Page Titles
This script scrapes page titles from a list of URLs using BeautifulSoup.
"""

import requests
from bs4 import BeautifulSoup
import random
import string

def scrape_page_title(url):
    """
    Scrape the title of a webpage given its URL.
    
    Args:
        url (str): The URL of the webpage to scrape
        
    Returns:
        str: The title of the webpage or an error message
    """
    try:
        # Send a GET request to the URL
        headers = {
            'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36'
        }
        response = requests.get(url, headers=headers, timeout=10)
        response.raise_for_status()  # Raise an exception for bad status codes
        
        # Parse the HTML content using BeautifulSoup
        soup = BeautifulSoup(response.content, 'html.parser')
        
        # Find the title tag
        title_tag = soup.find('title')
        
        if title_tag:
            # Return the text content of the title tag, stripped of extra whitespace
            return title_tag.get_text().strip()
        else:
            return "No title found"
            
    except requests.exceptions.RequestException as e:
        return f"Error fetching URL: {str(e)}"
    except Exception as e:
        return f"Error parsing page: {str(e)}"

def scrape_multiple_pages(urls):
    """
    Scrape titles from multiple URLs.
    
    Args:
        urls (list): A list of URLs to scrape
        
    Returns:
        dict: A dictionary mapping URLs to their titles
    """
    results = {}
    for url in urls:
        print(f"Scraping: {url}")
        title = scrape_page_title(url)
        results[url] = title
        print(f"Title: {title}\n")
    
    return results

def save_results_to_file(results, filename):
    """
    Save the scraping results to a text file.
    
    Args:
        results (dict): Dictionary of URLs and their titles
        filename (str): Name of the file to save results to
    """
    with open(filename, 'w', encoding='utf-8') as f:
        f.write("Web Page Titles Scraping Results\n")
        f.write("=" * 40 + "\n\n")
        for url, title in results.items():
            f.write(f"URL: {url}\n")
            f.write(f"Title: {title}\n")
            f.write("-" * 40 + "\n")

def generate_random_filename(extension=".txt"):
    """
    Generate a random filename.
    
    Args:
        extension (str): File extension to use
        
    Returns:
        str: Randomly generated filename
    """
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))
    return f"scraping_results_{random_string}{extension}"

if __name__ == "__main__":
    # Example URLs to scrape
    urls_to_scrape = [
        "https://httpbin.org/html",  # Test page with HTML
        "https://example.com",       # Example domain
        "https://httpbin.org/json"   # This will likely have no title
    ]
    
    print("Starting web scraping for page titles...\n")
    
    # Scrape the titles
    scraping_results = scrape_multiple_pages(urls_to_scrape)
    
    # Generate a random filename and save results
    output_filename = generate_random_filename(".txt")
    save_results_to_file(scraping_results, output_filename)
    
    print(f"Scraping completed! Results saved to {output_filename}")
    
    # Print summary
    print("\nSummary:")
    for url, title in scraping_results.items():
        print(f"- {url}: {title}")