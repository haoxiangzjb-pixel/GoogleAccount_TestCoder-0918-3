import random
import string

# Generate a random filename
def generate_random_filename():
    letters = string.ascii_lowercase
    random_string = ''.join(random.choice(letters) for i in range(10))
    return f"{random_string}.py"

# Django view code
view_code = '''
from django.shortcuts import render
from django.http import HttpResponse

def my_template_view(request):
    """
    A Django view that renders a template
    """
    context = {
        'title': 'My Django App',
        'message': 'Hello from Django!',
        'items': ['item1', 'item2', 'item3']
    }
    return render(request, 'my_template.html', context)

def home_view(request):
    """
    A simple home view
    """
    return HttpResponse("Welcome to the home page!")
'''

# Generate random filename
filename = generate_random_filename()
filepath = f"django_project/{filename}"

# Write the view code to the file
with open(filepath, 'w') as f:
    f.write(view_code)

print(f"View saved to {filepath}")