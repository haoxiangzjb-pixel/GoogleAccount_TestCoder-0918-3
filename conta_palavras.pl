#!/usr/bin/perl
use strict;
use warnings;
use File::Temp qw(tempfile);

# Texto de exemplo - você pode substituir por qualquer texto
my $texto = "Este é um exemplo de texto para contar palavras. Este texto contém várias palavras repetidas e outras diferentes. A contagem de palavras é importante para análise de texto.";

# Cria um hash para armazenar a contagem de cada palavra
my %contagem_palavras;

# Remove pontuação e converte para minúsculas, depois divide em palavras
$texto =~ s/[[:punct:]]//g;  # Remove pontuação
my @palavras = split /\s+/, lc($texto);

# Conta cada palavra
foreach my $palavra (@palavras) {
    if ($palavra) {  # Verifica se a palavra não é vazia
        $contagem_palavras{$palavra}++;
    }
}

# Cria um arquivo temporário com nome aleatório
my ($fh, $nome_arquivo) = tempfile(DIR => '/workspace', SUFFIX => '.txt', UNLINK => 0);

print $fh "Contagem de palavras:\n";
print $fh "-" x 20 . "\n";

# Escreve a contagem no arquivo
foreach my $palavra (sort keys %contagem_palavras) {
    print $fh "$palavra: $contagem_palavras{$palavra}\n";
}

close $fh;

print "Contagem de palavras salva no arquivo: $nome_arquivo\n";

# Opcional: exibe o conteúdo do arquivo
open my $leitura, '<', $nome_arquivo or die "Não foi possível abrir o arquivo: $!";
while (my $linha = <$leitura>) {
    print $linha;
}
close $leitura;