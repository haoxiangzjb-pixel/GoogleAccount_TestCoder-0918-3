import requests
from bs4 import BeautifulSoup
import random
import string

def scrape_page_title(url):
    """Scrapes the title from a given URL."""
    try:
        response = requests.get(url)
        response.raise_for_status()  # Raise an exception for bad status codes
        soup = BeautifulSoup(response.text, 'html.parser')
        title_tag = soup.find('title')
        if title_tag:
            return title_tag.get_text(strip=True)
        else:
            return "No title found"
    except requests.exceptions.RequestException as e:
        print(f"Error fetching {url}: {e}")
        return None
    except Exception as e:
        print(f"An error occurred while scraping {url}: {e}")
        return None

def save_titles_to_file(titles, filename):
    """Saves a list of titles to a text file."""
    with open(filename, 'w', encoding='utf-8') as f:
        for title in titles:
            f.write(title + '\n')

def generate_random_filename(extension=".txt"):
    """Generates a random filename."""
    random_name = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    return f"{random_name}{extension}"

if __name__ == "__main__":
    # Example list of URLs to scrape
    urls_to_scrape = [
        "https://httpbin.org/html",
        "https://example.com",
        # Add more URLs as needed
    ]

    titles = []
    for url in urls_to_scrape:
        title = scrape_page_title(url)
        if title:
            titles.append(f"{url}: {title}")
            print(f"Scraped: {title}")

    if titles:
        output_filename = generate_random_filename(".txt")
        save_titles_to_file(titles, output_filename)
        print(f"Titles saved to {output_filename}")
    else:
        print("No titles were scraped.")