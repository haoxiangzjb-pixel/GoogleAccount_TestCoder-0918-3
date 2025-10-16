#!/usr/bin/perl
use strict;
use warnings;
use File::Basename;

# 函数：生成随机文件名
sub generate_random_filename {
    my $length = 8;
    my @chars = ('a'..'z', 'A'..'Z', '0'..'9');
    my $random_name = '';
    for (1..$length) {
        $random_name .= $chars[rand @chars];
    }
    return $random_name . '.pl';
}

# 检查命令行参数
if (@ARGV != 1) {
    print "用法: $0 <日志文件路径>\n";
    exit 1;
}

my $log_file = $ARGV[0];

# 检查日志文件是否存在
unless (-e $log_file) {
    print "错误: 日志文件 '$log_file' 不存在\n";
    exit 1;
}

# 打开日志文件
open(my $fh, '<', $log_file) or die "无法打开文件 '$log_file': $!";

# 统计错误次数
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

# 创建包含统计结果的Perl脚本
my $random_filename = generate_random_filename();
open(my $output_fh, '>', $random_filename) or die "无法创建文件 '$random_filename': $!";

print $output_fh "#!/usr/bin/perl\n";
print $output_fh "# 日志错误统计结果\n";
print $output_fh "# 生成时间: " . localtime() . "\n";
print $output_fh "# 源日志文件: $log_file\n\n";
print $output_fh "# 错误总数: $error_count\n";
print $output_fh "# 错误详情:\n";

foreach my $error_line (@error_lines) {
    print $output_fh "# - $error_line\n";
}

print $output_fh "\n# 可以在脚本中使用以下变量:\n";
print $output_fh "our \$error_count = $error_count;\n";
print $output_fh "our \@error_lines = (\n";
foreach my $error_line (@error_lines) {
    print $output_fh "    q{$error_line},\n";
}
print $output_fh ");\n";

close($output_fh);

print "日志分析完成!\n";
print "错误总数: $error_count\n";
print "结果已保存到: $random_filename\n";

if (@error_lines) {
    print "检测到的错误:\n";
    foreach my $error_line (@error_lines) {
        print "  - $error_line\n";
    }
} else {
    print "未检测到错误。\n";
}