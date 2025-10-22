# Dart 网络数据获取和保存工具

这个Dart程序包含异步函数，用于获取网络数据并将其保存到随机命名的.dart文件中。

## 功能

1. `fetchNetworkDataAndSave` - 使用Dart内置的HttpClient获取网络数据
2. `fetchNetworkDataAndSaveWithHttp` - 使用http包获取网络数据（需要额外依赖）

## 使用方法

### 安装依赖

```bash
dart pub get
```

### 运行程序

```bash
dart run network_data_fetcher.dart
```

### 代码示例

```dart
// 使用内置HttpClient
final filePath = await fetchNetworkDataAndSave(
  url: 'https://jsonplaceholder.typicode.com/posts/1',
  directory: './', // 可以指定保存目录
);

// 使用http包（需要先添加依赖）
final filePath2 = await fetchNetworkDataAndSaveWithHttp(
  url: 'https://jsonplaceholder.typicode.com/posts/1',
  directory: './',
);
```

## 文件说明

- `network_data_fetcher.dart` - 主要的Dart程序文件
- `pubspec.yaml` - 项目配置和依赖文件

## 输出

程序会生成一个随机命名的.dart文件（如 `data_210083.dart`），其中包含从网络获取的数据。

## 依赖

- `http` 包（用于第二个实现）
- Dart SDK 2.17.0 或更高版本