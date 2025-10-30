#!/usr/bin/perl
use strict;
use warnings;

# 日志分析结果
my %log_stats = (
    total_errors => 5,
    warning_count => 2,
    critical_count => 2,
);

# 错误详情
my @error_details = (
    "2023-10-01 10:05:23 ERROR Database connection failed",
    "2023-10-01 10:08:30 ERROR Failed to process request",
    "2023-10-01 10:09:45 CRITICAL Server overload",
    "2023-10-01 10:11:15 ERROR Authentication failure",
    "2023-10-01 10:13:45 FATAL System shutdown",
);

# 打印统计信息
print "日志分析统计:\n";
print "总错误数: $log_stats{total_errors}\n";
print "警告数: $log_stats{warning_count}\n";
print "严重错误数: $log_stats{critical_count}\n";
print "\n错误详情:\n";
for my $i (0..$#error_details) {
    print "错误 $i: $error_details[$i]\n";
}
