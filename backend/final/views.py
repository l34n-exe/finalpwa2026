from django.http import HttpResponse

def cuadrado(request, numero):
    numero = int(numero)
    return HttpResponse(f"El cuadrado de {numero} es {numero ** 2}.")