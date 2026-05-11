#!/usr/bin/env python3
"""
A script to scrape page titles from URLs using BeautifulSoup.
"""

import requests
from bs4 import BeautifulSoup
import sys


def scrape_title(url: str) -> str | None:
    """
    Fetches the HTML content of a URL and extracts the page title.

    Args:
        url (str): The URL to scrape.

    Returns:
        str | None: The page title if found, otherwise None.
    """
    try:
        headers = {
            "User-Agent": "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36"
        }
        response = requests.get(url, headers=headers, timeout=10)
        response.raise_for_status()

        soup = BeautifulSoup(response.text, "html.parser")

        if soup.title and soup.title.string:
            return soup.title.string.strip()
        return None

    except requests.exceptions.RequestException as e:
        print(f"Error fetching {url}: {e}", file=sys.stderr)
        return None
    except Exception as e:
        print(f"Error parsing {url}: {e}", file=sys.stderr)
        return None


def main():
    if len(sys.argv) < 2:
        print("Usage: python qptfetnb.py <url> [url2 ...]")
        print("Example: python qptfetnb.py https://www.example.com")
        sys.exit(1)

    urls = sys.argv[1:]

    for url in urls:
        if not url.startswith(("http://", "https://")):
            url = "https://" + url
        
        title = scrape_title(url)
        if title:
            print(f"Title of {url}: {title}")
        else:
            print(f"Could not retrieve title for {url}")


if __name__ == "__main__":
    main()
