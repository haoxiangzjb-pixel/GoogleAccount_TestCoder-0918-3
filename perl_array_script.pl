#!/usr/bin/perl
use strict;
use warnings;

# Crear un array de ejemplo
my @array = qw/manzana banana cereza dátiles endrina/;
print "Array original: @array\n";

# Manipular el array: añadir un elemento
push @array, "fresa";
print "Array después de añadir 'fresa': @array\n";

# Manipular el array: eliminar el primer elemento
my $elemento_eliminado = shift @array;
print "Elemento eliminado: $elemento_eliminado\n";
print "Array después de eliminar el primer elemento: @array\n";

# Manipular el array: ordenar alfabéticamente
@array = sort @array;
print "Array ordenado: @array\n";

# Guardar el array manipulado en un archivo con nombre aleatorio
my $nombre_archivo = "array_salida_" . int(rand(10000)) . ".txt";
open my $fh, '>', $nombre_archivo or die "No se pudo abrir el archivo '$nombre_archivo': $!";
print $fh "Array manipulado:\n";
print $fh join("\n", @array);
print $fh "\n";
close $fh;

print "Array guardado en el archivo: $nombre_archivo\n";