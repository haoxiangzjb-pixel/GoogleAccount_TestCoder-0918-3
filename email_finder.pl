#!/usr/bin/perl
use strict;
use warnings;

# Регулярное выражение для поиска email адресов
# Этот паттерн является упрощённым и подходит для базовых случаев
my $email_regex = qr/\b[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}\b/;

# Пример текста, в котором будем искать email
my $text = "Контактная информация: john.doe\@example.com, jane_smith\@test.org, а также support\@company.co.uk. Неверный email: not-an-email.";

print "Найденные email адреса:\n";
while ($text =~ /$email_regex/g) {
    print "- $&\n";
}

# Сохранение найденных email в файл со случайным именем
my @found_emails = $text =~ /$email_regex/g;
if (@found_emails) {
    # Генерация случайного имени файла
    my $random_filename = "found_emails_" . int(rand(10000)) . ".txt";
    open my $fh, '>', $random_filename or die "Не могу открыть файл '$random_filename' для записи: $!";
    foreach my $email (@found_emails) {
        print $fh "$email\n";
    }
    close $fh;
    print "\nНайденные email адреса сохранены в файл: $random_filename\n";
} else {
    print "\nEmail адреса не найдены.\n";
}