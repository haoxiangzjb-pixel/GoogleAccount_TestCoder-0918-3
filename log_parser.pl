#!/usr/bin/perl
use strict;
use warnings;
use File::Basename;

# 生成随机文件名
sub generate_random_name {
    my $random_name = "log_stats_" . int(rand(10000)) . ".pl";
    return $random_name;
}

# 解析日志并统计错误
sub parse_log_file {
    my ($log_file) = @_;
    
    unless (-e $log_file) {
        print "错误: 日志文件 $log_file 不存在\n";
        return;
    }
    
    open(my $fh, '<', $log_file) or die "无法打开日志文件 $log_file: $!";
    
    my $error_count = 0;
    my $warning_count = 0;
    my $info_count = 0;
    my @error_lines = ();
    
    while (my $line = <$fh>) {
        chomp $line;
        
        # 统计错误
        if ($line =~ /ERROR|Error|error|FATAL|Fatal/) {
            $error_count++;
            push @error_lines, $line;
        }
        # 统计警告
        elsif ($line =~ /WARNING|Warning|warning/) {
            $warning_count++;
        }
        # 统计信息
        elsif ($line =~ /INFO|Info|info/) {
            $info_count++;
        }
    }
    
    close($fh);
    
    # 生成随机命名的输出文件
    my $output_file = generate_random_name();
    
    # 写入统计结果到新文件
    open(my $out_fh, '>', $output_file) or die "无法创建输出文件 $output_file: $!";
    
    print $out_fh "#!/usr/bin/perl\n";
    print $out_fh "use strict;\n";
    print $out_fh "use warnings;\n\n";
    
    print $out_fh "# 日志分析统计结果\n";
    print $out_fh "# 源日志文件: $log_file\n\n";
    
    print $out_fh "# 错误统计\n";
    print $out_fh "my \$error_count = $error_count;\n";
    print $out_fh "my \$warning_count = $warning_count;\n";
    print $out_fh "my \$info_count = $info_count;\n\n";
    
    print $out_fh "# 错误详情\n";
    print $out_fh "my \@error_lines = (\n";
    foreach my $error_line (@error_lines) {
        # 转义引号和反斜杠
        $error_line =~ s/\\/\\\\/g;
        $error_line =~ s/"/\\"/g;
        print $out_fh "    \"$error_line\",\n";
    }
    print $out_fh ");\n\n";
    
    print $out_fh "# 打印统计结果\n";
    print $out_fh "print \"日志分析结果:\\n\";\n";
    print $out_fh "print \"错误数量: \$error_count\\n\";\n";
    print $out_fh "print \"警告数量: \$warning_count\\n\";\n";
    print $out_fh "print \"信息数量: \$info_count\\n\";\n";
    print $out_fh "print \"总错误行数: \" . scalar(\@error_lines) . \"\\n\";\n\n";
    
    print $out_fh "# 如果需要查看错误详情，取消下面的注释\n";
    print $out_fh "# foreach my \$error (\\@error_lines) {\n";
    print $out_fh "#     print \"错误: \$error\\n\";\n";
    print $out_fh "# }\n";
    
    close($out_fh);
    
    print "日志分析完成！\n";
    print "统计结果已保存到: $output_file\n";
    print "错误数量: $error_count\n";
    print "警告数量: $warning_count\n";
    print "信息数量: $info_count\n";
}

# 主程序
if (@ARGV < 1) {
    print "用法: $0 <日志文件路径>\n";
    print "示例: $0 /path/to/logfile.log\n";
    exit 1;
}

my $log_file = $ARGV[0];
parse_log_file($log_file);