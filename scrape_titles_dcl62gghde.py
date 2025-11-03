#!/usr/bin/env python3
"""
Web Page Title Scraper
This script uses BeautifulSoup to scrape titles from web pages.
"""

import requests
from bs4 import BeautifulSoup
import sys
import random
import string

def scrape_page_title(url):
    """
    Scrape the title from a given URL
    """
    try:
        # Add headers to avoid being blocked by some websites
        headers = {
            'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36'
        }
        
        response = requests.get(url, headers=headers)
        response.raise_for_status()  # Raise an exception for bad status codes
        
        soup = BeautifulSoup(response.text, 'html.parser')
        
        # Find the title tag
        title_tag = soup.find('title')
        
        if title_tag:
            return title_tag.get_text().strip()
        else:
            return "No title found"
            
    except requests.exceptions.RequestException as e:
        print(f"Error fetching the URL: {e}")
        return None
    except Exception as e:
        print(f"An error occurred: {e}")
        return None

def scrape_multiple_pages(urls):
    """
    Scrape titles from multiple URLs
    """
    titles = {}
    for url in urls:
        print(f"Scraping: {url}")
        title = scrape_page_title(url)
        titles[url] = title
        if title:
            print(f"Title: {title}")
        else:
            print("Failed to scrape title")
        print("-" * 50)
    
    return titles

def generate_random_filename(extension=".py"):
    """
    Generate a random filename with the given extension
    """
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"scraped_titles_{random_string}{extension}"

if __name__ == "__main__":
    # Example URLs to scrape
    example_urls = [
        "https://httpbin.org/html",
        "https://example.com",
        "https://httpbin.org/robots.txt"  # This won't have a title
    ]
    
    print("Web Page Title Scraper using BeautifulSoup")
    print("=" * 50)
    
    # If URLs are provided as command line arguments, use those instead
    if len(sys.argv) > 1:
        urls_to_scrape = sys.argv[1:]
    else:
        urls_to_scrape = example_urls
    
    # Scrape titles from the provided URLs
    scraped_titles = scrape_multiple_pages(urls_to_scrape)
    
    # Save results to a file
    output_filename = generate_random_filename(".txt")
    with open(output_filename, 'w', encoding='utf-8') as f:
        f.write("Scraped Page Titles\n")
        f.write("=" * 30 + "\n")
        for url, title in scraped_titles.items():
            f.write(f"URL: {url}\n")
            f.write(f"Title: {title}\n")
            f.write("-" * 30 + "\n")
    
    print(f"\nResults saved to: {output_filename}")
    
    # Print summary
    successful_scrapes = sum(1 for title in scraped_titles.values() if title and title != "No title found")
    print(f"\nSuccessfully scraped {successful_scrapes} out of {len(scraped_titles)} pages")