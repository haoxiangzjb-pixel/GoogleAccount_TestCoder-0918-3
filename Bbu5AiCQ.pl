#!/usr/bin/perl
# 统计结果文件
# 生成时间: Sat Oct 18 05:05:32 2025

my $log_file = 'sample.log';
my $error_count = 3;
my @error_lines = (
    '2023-01-01 10:00:05 ERROR Database connection failed',
    '2023-01-01 10:00:15 ERROR Invalid credentials',
    '2023-01-01 10:00:25 ERROR Server timeout',
);

print "日志文件: $log_file\\n";
print "错误总数: $error_count\\n";
print "错误详情:\\n";
for my $error (@error_lines) {
    print "  $error\\n";
}
