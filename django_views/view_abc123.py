from django.shortcuts import render

def my_template_view(request):
    """
    A simple Django view that renders a template.
    """
    context = {
        'message': 'Hello from the rendered template!',
    }
    return render(request, 'my_template.html', context)
