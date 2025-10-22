import requests
from bs4 import BeautifulSoup

def scrape_page_titles(urls):
    """
    Scrape page titles from a list of URLs
    """
    titles = []
    headers = {
        'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36'
    }
    
    for url in urls:
        try:
            response = requests.get(url, headers=headers)
            response.raise_for_status()
            
            soup = BeautifulSoup(response.text, 'html.parser')
            title_tag = soup.find('title')
            
            if title_tag:
                title = title_tag.get_text().strip()
            else:
                title = "No title found"
                
            titles.append({
                'url': url,
                'title': title
            })
            
        except requests.RequestException as e:
            print(f"Error fetching {url}: {e}")
            titles.append({
                'url': url,
                'title': f"Error: {e}"
            })
    
    return titles

# Example usage
if __name__ == "__main__":
    urls = ['https://example.com', 'https://httpbin.org/html']
    results = scrape_page_titles(urls)
    for item in results:
        print(f"URL: {item['url']}, Title: {item['title']}")
