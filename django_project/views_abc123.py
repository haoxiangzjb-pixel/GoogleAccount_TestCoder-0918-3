import random
import string
from django.shortcuts import render
from django.http import HttpResponse

def generate_random_string(length=10):
    """Generate a random string of fixed length."""
    letters = string.ascii_lowercase
    return ''.join(random.choice(letters) for i in range(length))

def random_view_name(request):
    """
    A Django view that renders a template.
    """
    # Sample context data
    context = {
        'title': 'Random Django View',
        'message': 'Hello from a dynamically created Django view!',
        'random_string': generate_random_string(15),
    }
    # Render the template with context
    return render(request, 'sample_template.html', context)

# Additional view for demonstration
def another_random_view(request):
    """
    Another Django view that renders a template with different context.
    """
    context = {
        'title': 'Another Random View',
        'items': ['Django', 'Python', 'Web Development', 'Templates'],
    }
    return render(request, 'another_template.html', context)