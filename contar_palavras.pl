#!/usr/bin/perl
use strict;
use warnings;
use File::Temp qw(tempfile);

# Texto de exemplo - você pode modificar conforme necessário
my $texto = "Este é um exemplo de texto para contar palavras. Este texto contém várias palavras repetidas e únicas. 
A contagem de palavras é feita usando um hash em Perl. O script irá salvar os resultados em um arquivo com nome aleatório.";

# Criar um hash para armazenar a contagem de palavras
my %contagem_palavras;

# Converter o texto para minúsculas e dividir em palavras
$texto = lc($texto);
my @palavras = split(/\s+/, $texto);

# Remover pontuação das palavras e contar
foreach my $palavra (@palavras) {
    $palavra =~ s/[^\w]//g;  # Remover caracteres não alfanuméricos
    next if $palavra eq '';  # Pular palavras vazias
    $contagem_palavras{$palavra}++;
}

# Criar um arquivo temporário com nome aleatório
my ($fh, $nome_arquivo) = tempfile(DIR => '/workspace', SUFFIX => '.txt', UNLINK => 0);
print "Arquivo de saída: $nome_arquivo\n";

# Escrever a contagem de palavras no arquivo
foreach my $palavra (sort keys %contagem_palavras) {
    print $fh "$palavra: $contagem_palavras{$palavra}\n";
}

close($fh);

print "Contagem de palavras concluída e salva no arquivo: $nome_arquivo\n";