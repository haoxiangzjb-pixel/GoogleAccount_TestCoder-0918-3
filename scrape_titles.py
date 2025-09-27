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

def generate_random_filename():
    """Generates a random .py filename."""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))
    return f"scraped_titles_{random_string}.py"

if __name__ == "__main__":
    # Example URL list, you can modify this
    urls = [
        "https://httpbin.org/html",
        "https://example.com",
        # Add more URLs as needed
    ]

    titles = {}
    for url in urls:
        title = scrape_page_title(url)
        if title:
            titles[url] = title

    # Generate a random filename for the output script
    output_filename = generate_random_filename()

    # Write the scraped titles to the randomly named Python file
    with open(output_filename, 'w') as f:
        f.write("# Scraped Page Titles\n\n")
        f.write("titles = {\n")
        for url, title in titles.items():
            f.write(f"    '{url}': '{title}',\n")
        f.write("}\n\n")
        f.write("if __name__ == '__main__':\n")
        f.write("    for url, title in titles.items():\n")
        f.write("        print(f'{url}: {title}')\n")

    print(f"Scraped titles saved to {output_filename}")