use strict;
use warnings;

my $text = "Контактная информация: john.doe@example.com или jane.smith@test.org для получения дополнительной информации. Также можно писать на admin@mysite.net.";

my @emails = $text =~ /[\w\.\-]+@[\w\-]+(\.[\w\-]+)+/g;

print "Найденные email: ", join(", ", @emails), "\n";
