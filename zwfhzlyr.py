import random
import string
from django.shortcuts import render
from django.http import HttpResponse

def random_string_generator(length=10):
    """Generate a random string of fixed length"""
    letters = string.ascii_lowercase
    return ''.join(random.choice(letters) for i in range(length))

def sample_view(request):
    """
    A simple Django view that renders a template
    """
    context = {
        'message': 'Hello from Django!',
        'random_value': random_string_generator(),
    }
    # This would render a template named 'sample_template.html'
    # Make sure you have this template in your templates directory
    return render(request, 'sample_template.html', context)

# Alternative view that returns a simple HttpResponse
def simple_view(request):
    """A simple Django view that returns a HttpResponse"""
    return HttpResponse("Hello, this is a simple Django view!")