# Nombre del ejecutable
EXECUTABLE = myprogram

# Regla por defecto
all:
	@echo "Ejecutable: $(EXECUTABLE)"

# Compilar (ejemplo)
$(EXECUTABLE):
	gcc -o $(EXECUTABLE) main.c

# Limpiar
clean:
	rm -f $(EXECUTABLE)
