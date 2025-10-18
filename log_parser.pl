#!/usr/bin/perl
use strict;
use warnings;
use File::Basename;

# 生成随机文件名
sub generate_random_filename {
    my $length = 8;
    my @chars = ('a'..'z', 'A'..'Z', '0'..'9');
    my $random_name = '';
    for (1..$length) {
        $random_name .= $chars[rand @chars];
    }
    return $random_name . '.pl';
}

# 统计错误次数的函数
sub count_errors {
    my ($log_file) = @_;
    
    # 如果日志文件不存在，则创建一个示例日志文件
    if (!-e $log_file) {
        print "日志文件 $log_file 不存在，创建示例日志文件...\n";
        open(my $fh, '>', $log_file) or die "无法创建示例日志文件: $!";
        print $fh "2023-01-01 10:00:01 INFO Application started\n";
        print $fh "2023-01-01 10:00:05 ERROR Database connection failed\n";
        print $fh "2023-01-01 10:00:10 INFO User login successful\n";
        print $fh "2023-01-01 10:00:15 ERROR Invalid credentials\n";
        print $fh "2023-01-01 10:00:20 DEBUG Processing request\n";
        print $fh "2023-01-01 10:00:25 ERROR Server timeout\n";
        print $fh "2023-01-01 10:00:30 INFO Application shutdown\n";
        close($fh);
    }
    
    open(my $fh, '<', $log_file) or die "无法打开日志文件 $log_file: $!";
    
    my $error_count = 0;
    my @error_lines = ();
    
    while (my $line = <$fh>) {
        chomp $line;
        if ($line =~ /ERROR/i) {
            $error_count++;
            push @error_lines, $line;
        }
    }
    
    close($fh);
    
    return ($error_count, \@error_lines);
}

# 主程序
print "Perl日志错误统计脚本\n";
print "=====================\n";

# 获取日志文件路径
my $log_file = $ARGV[0] || 'sample.log';

# 统计错误
my ($error_count, $error_lines) = count_errors($log_file);

print "在日志文件 '$log_file' 中找到 $error_count 个错误:\n";
for my $error_line (@$error_lines) {
    print "  $error_line\n";
}

# 生成随机文件名
my $random_filename = generate_random_filename();
print "\n将结果保存到随机命名的文件: $random_filename\n";

# 创建包含结果的Perl脚本
open(my $out_fh, '>', $random_filename) or die "无法创建输出文件 $random_filename: $!";

print $out_fh "#!/usr/bin/perl\n";
print $out_fh "# 统计结果文件\n";
print $out_fh "# 生成时间: " . localtime() . "\n\n";
print $out_fh "my \$log_file = '$log_file';\n";
print $out_fh "my \$error_count = $error_count;\n";
print $out_fh "my \@error_lines = (\n";
for my $error_line (@$error_lines) {
    print $out_fh "    '" . escape_perl_string($error_line) . "',\n";
}
print $out_fh ");\n\n";
print $out_fh "print \"日志文件: \$log_file\\\\n\";\n";
print $out_fh "print \"错误总数: \$error_count\\\\n\";\n";
print $out_fh "print \"错误详情:\\\\n\";\n";
print $out_fh "for my \$error (\@error_lines) {\n";
print $out_fh "    print \"  \$error\\\\n\";\n";
print $out_fh "}\n";

close($out_fh);

print "脚本已保存到: $random_filename\n";

# 转义字符串中的特殊字符，以便在Perl代码中使用
sub escape_perl_string {
    my $str = shift;
    $str =~ s/\\/\\\\/g;  # 转义反斜杠
    $str =~ s/'/\\'/g;    # 转义单引号
    return $str;
}