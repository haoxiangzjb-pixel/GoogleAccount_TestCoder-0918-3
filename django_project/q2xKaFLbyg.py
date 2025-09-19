from django.shortcuts import render
from django.http import HttpResponse

def my_template_view(request):
    """
    A Django view that renders a template
    """
    context = {
        'title': 'My Django Page',
        'message': 'Hello from the Django view!'
    }
    return render(request, 'my_template.html', context)

def alternative_view(request):
    """
    An alternative Django view that renders a template with different context
    """
    context = {
        'title': 'Alternative Page',
        'items': ['apple', 'banana', 'orange']
    }
    return render(request, 'alternative_template.html', context)