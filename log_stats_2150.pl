#!/usr/bin/perl
use strict;
use warnings
;

# 日志分析统计结果
# 源日志文件: /workspace/test.log

# 错误统计
my $error_count = 4;
my $warning_count = 2;
my $info_count = 3;

# 错误详情
my @error_lines = (
    "2023-10-20 10:00:10 ERROR Database connection failed",
    "2023-10-20 10:00:25 ERROR Invalid credentials",
    "2023-10-20 10:00:30 FATAL System crash",
    "2023-10-20 10:00:40 ERROR File not found",
);

# 打印统计结果
print "日志分析结果:\n";
print "错误数量: $error_count\n";
print "警告数量: $warning_count\n";
print "信息数量: $info_count\n";
print "总错误行数: " . scalar(@error_lines) . "\n";

# 如果需要查看错误详情，取消下面的注释
# foreach my $error (\2023-10-20 10:00:10 ERROR Database connection failed 2023-10-20 10:00:25 ERROR Invalid credentials 2023-10-20 10:00:30 FATAL System crash 2023-10-20 10:00:40 ERROR File not found) {
#     print "错误: $error\n";
# }
