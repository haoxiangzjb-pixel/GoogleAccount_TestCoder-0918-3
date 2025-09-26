#!/usr/bin/perl
use strict;
use warnings;

# Пример текста для поиска
my $text = "Please contact us at support@example.com or sales@company.org for more information. Invalid: @.com or user@.com";

# Регулярное выражение для поиска email
# Простое регулярное выражение: \b[\w.-]+@[\w.-]+\.\w{2,}\b
# \b - граница слова
# [\w.-]+ - одна или более букв, цифр, точек или дефисов (до @)
# @ - доска
# [\w.-]+ - одна или более букв, цифр, точек или дефисов (после @ до точки)
# \. - точка
# \w{2,} - две или более букв или цифр (домен верхнего уровня)
# \b - граница слова
my @emails = $text =~ /\b[\w\.\-]+@[\w\.\-]+\.\w{2,}\b/g;

print "Найденные email адреса:\n";
foreach my $email (@emails) {
    print " - $email\n";
}