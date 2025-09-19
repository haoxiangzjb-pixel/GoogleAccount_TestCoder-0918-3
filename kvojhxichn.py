from django.shortcuts import render

def my_template_view(request):
    """
    A Django view that renders a template.
    """
    context = {
        'title': 'My Django Page',
        'content': 'Hello, this is rendered from a Django template!'
    }
    return render(request, 'my_template.html', context)