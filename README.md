# Dart异步网络数据获取程序

此项目演示了如何使用Dart异步函数获取网络数据并将其保存到随机命名的.dart文件中。

## 代码说明

`network_data_fetcher.dart` 文件包含：

1. 使用Dart异步函数获取网络数据的函数
2. 生成随机文件名并保存数据的函数
3. 主函数，协调整个流程

## 代码结构

```dart
import 'dart:io';
import 'dart:math';
import 'package:http/http.dart' as http;

/// 异步函数：获取网络数据并保存到随机命名的.dart文件中
Future<String> fetchAndSaveNetworkData(String url) async {
  try {
    print('开始获取网络数据...');
    
    // 发送HTTP GET请求
    final response = await http.get(Uri.parse(url));
    
    if (response.statusCode == 200) {
      print('网络数据获取成功！');
      
      // 生成随机文件名
      String randomFileName = generateRandomFileName();
      String filePath = '/workspace/$randomFileName.dart';
      
      // 将获取的数据写入随机命名的.dart文件
      File file = File(filePath);
      await file.writeAsString(response.body);
      
      print('数据已保存到文件: $filePath');
      return filePath;
    } else {
      throw Exception('请求失败，状态码: ${response.statusCode}');
    }
  } catch (e) {
    print('发生错误: $e');
    rethrow;
  }
}

/// 生成随机文件名
String generateRandomFileName() {
  const chars = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
  Random random = Random();
  
  String randomString = String.fromCharCodes(
    Iterable.generate(10, (_) => chars.codeUnitAt(random.nextInt(chars.length)))
  );
  
  return 'random_$randomString';
}

/// 主函数 - 演示用法
void main() async {
  try {
    // 使用示例URL获取数据（这里使用一个公共API作为示例）
    String url = 'https://jsonplaceholder.typicode.com/posts/1';
    
    String savedFilePath = await fetchAndSaveNetworkData(url);
    print('文件保存成功: $savedFilePath');
    
    // 验证文件是否创建成功
    File file = File(savedFilePath);
    if (await file.exists()) {
      print('验证: 文件确实已创建');
      print('文件大小: ${await file.length()} 字节');
    }
  } catch (e) {
    print('程序执行出错: $e');
  }
}
```

## 运行说明

要运行此代码，您需要：

1. 安装Dart SDK
2. 在项目目录中运行 `dart pub get` 获取依赖
3. 运行 `dart network_data_fetcher.dart`

## 生成的文件

程序运行后会生成一个随机命名的.dart文件，例如 `random_abcd1234ef.dart`，其中包含从网络请求获取的数据。

## 依赖

- Dart SDK 2.17+
- http package 0.13.5+