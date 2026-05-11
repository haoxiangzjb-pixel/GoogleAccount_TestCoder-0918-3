#!/usr/bin/perl
use strict;
use warnings;

# Регулярное выражение для поиска email
my $email_regex = qr/[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}/;

# Пример текста для поиска
my $text = q{
Контактная информация:
support@example.com
info@test-domain.org
user.name+tag@subdomain.co.uk
invalid-email@
another.invalid@domain
valid_email123@company.io
};

# Поиск всех email в тексте
my @emails = ($text =~ /($email_regex)/g);

print "Найденные email адреса:\n";
foreach my $email (@emails) {
    print "  - $email\n";
}

# Генерация случайного имени файла
my $random_name = "emails_" . int(rand(10000)) . ".txt";

# Сохранение результатов в файл со случайным именем
open(my $fh, '>', $random_name) or die "Не удалось открыть файл $random_name: $!";
print $fh "Найденные email адреса:\n";
foreach my $email (@emails) {
    print $fh "$email\n";
}
close($fh);

print "\nРезультаты сохранены в файл: $random_name\n";
