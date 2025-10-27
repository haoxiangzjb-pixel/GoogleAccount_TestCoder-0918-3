from django.shortcuts import render
from django.http import HttpResponse

def my_view(request):
    "
    A Django view that renders a template
    "
    context = {
        'title': 'My Page',
        'message': 'Hello from Django view!',
        'data': ['Item A', 'Item B', 'Item C']
    }
    return render(request, 'my_template.html', context)

# Additional example view
def home_view(request):
    "
    Home page view
    "
    context = {
        'title': 'Home Page',
        'welcome_message': 'Welcome to our Django application'
    }
    return render(request, 'home.html', context)
