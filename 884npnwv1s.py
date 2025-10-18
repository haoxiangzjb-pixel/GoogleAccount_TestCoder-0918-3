#!/usr/bin/env python3
"""
Web Scraper for Page Titles
This script scrapes page titles from a given URL using BeautifulSoup.
"""

import requests
from bs4 import BeautifulSoup
import sys


def scrape_page_title(url):
    """
    Scrape the title of a webpage given its URL.
    
    Args:
        url (str): The URL of the webpage to scrape
        
    Returns:
        str: The title of the webpage or an error message
    """
    try:
        # Add http:// if no protocol is specified
        if not url.startswith(('http://', 'https://')):
            url = 'http://' + url
            
        # Send GET request to the URL
        headers = {
            'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36'
        }
        response = requests.get(url, headers=headers)
        response.raise_for_status()  # Raise an exception for bad status codes
        
        # Parse the HTML content
        soup = BeautifulSoup(response.text, 'html.parser')
        
        # Find the title tag
        title_tag = soup.find('title')
        
        if title_tag:
            return title_tag.get_text().strip()
        else:
            return "No title found"
            
    except requests.exceptions.RequestException as e:
        return f"Error fetching the URL: {str(e)}"
    except Exception as e:
        return f"Error parsing the page: {str(e)}"


def scrape_multiple_pages(urls):
    """
    Scrape titles from multiple URLs.
    
    Args:
        urls (list): List of URLs to scrape
        
    Returns:
        dict: Dictionary mapping URLs to their titles
    """
    results = {}
    for url in urls:
        print(f"Scraping: {url}")
        title = scrape_page_title(url)
        results[url] = title
        print(f"Title: {title}\n")
    
    return results


if __name__ == "__main__":
    # Example usage
    if len(sys.argv) > 1:
        # If command line arguments are provided, use them as URLs
        urls_to_scrape = sys.argv[1:]
    else:
        # Default example URLs
        urls_to_scrape = [
            "https://httpbin.org/html",
            "https://example.com",
            "https://httpbin.org/robots.txt"  # This won't have a title
        ]
    
    print("Web Page Title Scraper")
    print("=" * 50)
    
    titles = scrape_multiple_pages(urls_to_scrape)
    
    # Optionally save results to a file
    with open("scraped_titles.txt", "w") as f:
        for url, title in titles.items():
            f.write(f"URL: {url}\nTitle: {title}\n\n")
    
    print("Results saved to scraped_titles.txt")