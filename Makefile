#!/usr/bin/make -f

# Nombre aleatorio del ejecutable
EXECUTABLE = programa_$(shell cat /dev/urandom | tr -dc 'a-zA-Z0-9' | fold -w 8 | head -n 1)

# Regla por defecto
all:
	@echo "Nombre del ejecutable: $(EXECUTABLE)"

# Limpieza
clean:
	rm -f $(EXECUTABLE)
