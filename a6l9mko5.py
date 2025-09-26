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
            return "No <title> tag found"
    except requests.RequestException as e:
        return f"Error fetching URL: {e}"
    except Exception as e:
        return f"An error occurred: {e}"

def generate_random_filename(extension=".py"):
    """Generates a random filename."""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))
    return f"{random_string}{extension}"

if __name__ == "__main__":
    url = input("Enter the URL to scrape the title from: ")
    title = scrape_page_title(url)
    print(f"Page Title: {title}")

    # Generate a random filename and save the script itself
    random_filename = generate_random_filename()
    with open(__file__, 'r') as source_file:
        source_code = source_file.read()

    with open(random_filename, 'w') as new_file:
        new_file.write(source_code)

    print(f"Script saved with a random name: {random_filename}")
