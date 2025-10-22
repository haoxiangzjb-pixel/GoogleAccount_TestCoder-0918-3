#!/usr/bin/perl
use strict;
use warnings;
use File::Basename;

# 检查命令行参数
if (@ARGV < 1) {
    print "用法: $0 <日志文件路径> [错误模式]\n";
    print "示例: $0 /var/log/app.log\n";
    print "      $0 /var/log/app.log 'ERROR'\n";
    exit 1;
}

my $log_file = $ARGV[0];
my $error_pattern = $ARGV[1] || 'error|Error|ERROR|fail|Fail|FAIL|critical|Critical|CRITICAL'; # 默认错误模式

# 检查日志文件是否存在
unless (-e $log_file) {
    print "错误: 日志文件 '$log_file' 不存在\n";
    exit 1;
}

# 打开日志文件
open(my $fh, '<', $log_file) or die "无法打开文件 '$log_file': $!";

my $error_count = 0;
my @error_lines = ();

# 逐行读取日志文件
while (my $line = <$fh>) {
    chomp $line;
    # 检查行中是否包含错误模式
    if ($line =~ /($error_pattern)/i) {
        $error_count++;
        push @error_lines, $line;
    }
}

close($fh);

# 输出统计结果
print "日志文件: $log_file\n";
print "错误模式: $error_pattern\n";
print "错误总数: $error_count\n";
print "\n错误详情:\n";
print "-" x 50 . "\n";

for my $i (0 .. $#error_lines) {
    print "错误 " . ($i + 1) . ": $error_lines[$i]\n";
}

print "\n统计完成。\n";

# 创建示例日志文件用于测试（如果需要）
sub create_sample_log {
    my $sample_log = 'sample.log';
    open(my $sample_fh, '>', $sample_log) or die "无法创建示例日志文件: $!";
    print $sample_fh "2023-01-01 10:00:00 INFO Application started\n";
    print $sample_fh "2023-01-01 10:01:00 ERROR Database connection failed\n";
    print $sample_fh "2023-01-01 10:02:00 INFO Retrying connection\n";
    print $sample_fh "2023-01-01 10:03:00 ERROR Failed to connect to database\n";
    print $sample_fh "2023-01-01 10:04:00 WARNING Memory usage high\n";
    print $sample_fh "2023-01-01 10:05:00 CRITICAL System overload\n";
    close($sample_fh);
    print "\n已创建示例日志文件: $sample_log\n";
}

# 如果需要创建示例日志文件，取消下面的注释
# create_sample_log();