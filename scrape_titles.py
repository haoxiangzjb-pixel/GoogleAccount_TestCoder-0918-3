#!/usr/bin/env python3
"""
Web scraper to extract page titles from URLs using BeautifulSoup.
Saves the results to a text file.
"""
import requests
from bs4 import BeautifulSoup
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension."""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def scrape_page_titles(urls):
    """
    Scrape page titles from a list of URLs.
    
    Args:
        urls (list): List of URLs to scrape titles from
    
    Returns:
        list: List of tuples containing (url, title)
    """
    headers = {
        'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36'
    }
    
    results = []
    
    for url in urls:
        try:
            response = requests.get(url, headers=headers, timeout=10)
            response.raise_for_status()  # Raise an exception for bad status codes
            
            soup = BeautifulSoup(response.text, 'html.parser')
            title_tag = soup.find('title')
            
            if title_tag:
                title = title_tag.get_text().strip()
            else:
                title = "No title found"
                
            results.append((url, title))
            print(f"Title from {url}: {title}")
            
        except requests.exceptions.RequestException as e:
            print(f"Error fetching {url}: {e}")
            results.append((url, f"Error: {e}"))
        except Exception as e:
            print(f"Unexpected error processing {url}: {e}")
            results.append((url, f"Error: {e}"))
    
    return results

def save_results_to_file(results, filename="scraped_titles.txt"):
    """
    Save the scraped titles to a text file.
    
    Args:
        results (list): List of tuples containing (url, title)
        filename (str): Name of the file to save results to
    """
    with open(filename, 'w', encoding='utf-8') as f:
        f.write("Scraped Page Titles\n")
        f.write("="*50 + "\n")
        for url, title in results:
            f.write(f"URL: {url}\n")
            f.write(f"Title: {title}\n")
            f.write("-"*50 + "\n")

def main():
    # Example URLs to scrape
    urls = [
        "https://httpbin.org/html",  # Simple test page
        "https://example.com",
        "https://httpbin.org/json"   # This might not have a title
    ]
    
    print("Starting to scrape page titles...")
    results = scrape_page_titles(urls)
    
    # Save results to a file
    save_results_to_file(results)
    print(f"\nScraping complete! Results saved to 'scraped_titles.txt'")
    
    # Generate a random filename as requested
    random_filename = generate_random_filename()
    print(f"Random filename generated: {random_filename}")

if __name__ == "__main__":
    main()