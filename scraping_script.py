import requests
from bs4 import BeautifulSoup
import random
import string

def scrape_page_titles(urls):
    """
    Scrape page titles from a list of URLs
    
    Args:
        urls (list): List of URLs to scrape titles from
    
    Returns:
        dict: Dictionary with URL as key and title as value
    """
    titles = {}
    
    for url in urls:
        try:
            # Add protocol if missing
            if not url.startswith(('http://', 'https://')):
                url = 'https://' + url
            
            response = requests.get(url, timeout=10)
            response.raise_for_status()  # Raise an exception for bad status codes
            
            soup = BeautifulSoup(response.content, 'html.parser')
            title_tag = soup.find('title')
            
            if title_tag:
                title = title_tag.get_text().strip()
            else:
                title = "No title found"
            
            titles[url] = title
            print(f"Title for {url}: {title}")
            
        except requests.RequestException as e:
            print(f"Error fetching {url}: {e}")
            titles[url] = f"Error: {e}"
        except Exception as e:
            print(f"Error parsing {url}: {e}")
            titles[url] = f"Error: {e}"
    
    return titles

def generate_random_filename():
    """
    Generate a random Python filename
    
    Returns:
        str: Random filename with .py extension
    """
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"scraped_titles_{random_string}.py"

def save_titles_to_file(titles, filename):
    """
    Save the scraped titles to a Python file
    
    Args:
        titles (dict): Dictionary of URLs and their titles
        filename (str): Name of the file to save to
    """
    with open(filename, 'w', encoding='utf-8') as f:
        f.write("# Scraped Page Titles\n")
        f.write("page_titles = {\n")
        
        for url, title in titles.items():
            f.write(f"    '{url}': '{title}',\n")
        
        f.write("}\n")
        
        f.write("\nif __name__ == '__main__':\n")
        f.write("    print('Scraped titles:')\n")
        f.write("    for url, title in page_titles.items():\n")
        f.write("        print(f'{url}: {title}')\n")
    
    print(f"Titles saved to {filename}")

def main():
    # Example URLs to scrape
    urls = [
        "https://example.com",
        "https://httpbin.org/html",
        "https://www.python.org"
    ]
    
    print("Starting to scrape page titles...")
    titles = scrape_page_titles(urls)
    
    # Generate a random filename
    filename = generate_random_filename()
    save_titles_to_file(titles, filename)

if __name__ == "__main__":
    main()