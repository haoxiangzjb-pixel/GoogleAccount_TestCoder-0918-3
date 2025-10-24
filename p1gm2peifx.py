from django.shortcuts import render
from django.http import HttpResponse

def home_view(request):
    """
    A Django view that renders a template
    """
    context = {
        'title': 'Welcome to our site',
        'message': 'This is a Django view rendering a template',
        'items': ['Item 1', 'Item 2', 'Item 3']
    }
    return render(request, 'home.html', context)

def about_view(request):
    """
    Another Django view that renders a different template
    """
    context = {
        'page_title': 'About Us',
        'about_content': 'This is the about page rendered by Django view'
    }
    return render(request, 'about.html', context)

# Example of a view with additional logic
def dynamic_view(request, template_name='dynamic.html'):
    """
    A more dynamic view that processes request data
    """
    context = {
        'request_method': request.method,
        'user_authenticated': request.user.is_authenticated if hasattr(request, 'user') else False,
    }
    
    # You can add more logic here to process data based on request
    if request.GET:
        context['query_params'] = dict(request.GET)
    
    return render(request, template_name, context)