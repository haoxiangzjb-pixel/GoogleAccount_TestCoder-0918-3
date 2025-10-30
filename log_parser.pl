#!/usr/bin/perl
use strict;
use warnings;
use File::Basename;

# 生成随机文件名的函数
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
if (@ARGV < 1) {
    print "用法: $0 <日志文件路径> [输出文件路径]\n";
    exit 1;
}

my $log_file = $ARGV[0];
my $output_file = $ARGV[1] || generate_random_filename();

# 检查日志文件是否存在
unless (-e $log_file) {
    print "错误: 日志文件 '$log_file' 不存在\n";
    exit 1;
}

# 打开日志文件
open(my $fh, '<', $log_file) or die "无法打开日志文件 '$log_file': $!";

# 统计错误
my $error_count = 0;
my $warning_count = 0;
my $critical_count = 0;
my @error_lines = ();

while (my $line = <$fh>) {
    chomp $line;
    
    # 检查错误关键词（不区分大小写）
    if ($line =~ /error|exception|fatal|critical|failure|failed/i) {
        $error_count++;
        push @error_lines, $line;
    }
    
    # 统计警告
    if ($line =~ /warning|warn/i) {
        $warning_count++;
    }
    
    # 统计严重错误
    if ($line =~ /critical|fatal/i) {
        $critical_count++;
    }
}

close($fh);

# 输出统计结果
print "日志文件分析结果:\n";
print "总错误数: $error_count\n";
print "警告数: $warning_count\n";
print "严重错误数: $critical_count\n";

# 创建输出脚本
open(my $out_fh, '>', $output_file) or die "无法创建输出文件 '$output_file': $!";

# 生成输出脚本内容
my $script_content = "#!/usr/bin/perl\n";
$script_content .= "use strict;\n";
$script_content .= "use warnings;\n\n";

# 添加统计信息
$script_content .= "# 日志分析结果\n";
$script_content .= "my %log_stats = (\n";
$script_content .= "    total_errors => $error_count,\n";
$script_content .= "    warning_count => $warning_count,\n";
$script_content .= "    critical_count => $critical_count,\n";
$script_content .= ");\n\n";

# 添加错误详情数组
$script_content .= "# 错误详情\n";
$script_content .= "my \@error_details = (\n";

foreach my $error_line (@error_lines) {
    # 转义引号和反斜杠
    $error_line =~ s/\\/\\\\/g;
    $error_line =~ s/"/\\"/g;
    $script_content .= "    \"$error_line\",\n";
}

$script_content .= ");\n\n";

# 添加打印统计信息的代码
$script_content .= "# 打印统计信息\n";
$script_content .= "print \"日志分析统计:\\n\";\n";
$script_content .= "print \"总错误数: \$log_stats{total_errors}\\n\";\n";
$script_content .= "print \"警告数: \$log_stats{warning_count}\\n\";\n";
$script_content .= "print \"严重错误数: \$log_stats{critical_count}\\n\";\n";
$script_content .= "print \"\\n错误详情:\\n\";\n";
$script_content .= "for my \$i (0..\$#error_details) {\n";
$script_content .= "    print \"错误 \$i: \$error_details[\$i]\\n\";\n";
$script_content .= "}\n";

# 写入内容到文件
print $out_fh $script_content;
close($out_fh);

print "分析结果已保存到: $output_file\n";
print "脚本内容:\n";
print `cat $output_file`;
