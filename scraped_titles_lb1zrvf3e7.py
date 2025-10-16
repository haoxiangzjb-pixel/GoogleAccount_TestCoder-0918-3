# Scraped Page Titles
page_titles = {
    'https://example.com': 'Example Domain',
    'https://httpbin.org/html': 'No title found',
    'https://www.python.org': 'Welcome to Python.org',
}

if __name__ == '__main__':
    print('Scraped titles:')
    for url, title in page_titles.items():
        print(f'{url}: {title}')
