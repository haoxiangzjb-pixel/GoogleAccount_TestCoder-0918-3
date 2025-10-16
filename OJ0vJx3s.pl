#!/usr/bin/perl
# 日志错误统计结果
# 生成时间: Thu Oct 16 11:55:46 2025
# 源日志文件: /workspace/sample.log

# 错误总数: 4
# 错误详情:
# - 2023-01-01 10:00:02 ERROR Database connection failed
# - 2023-01-01 10:00:04 ERROR Invalid user credentials
# - 2023-01-01 10:00:06 ERROR Database timeout
# - 2023-01-01 10:00:08 ERROR File not found

# 可以在脚本中使用以下变量:
our $error_count = 4;
our @error_lines = (
    q{2023-01-01 10:00:02 ERROR Database connection failed},
    q{2023-01-01 10:00:04 ERROR Invalid user credentials},
    q{2023-01-01 10:00:06 ERROR Database timeout},
    q{2023-01-01 10:00:08 ERROR File not found},
);
