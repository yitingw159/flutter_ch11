# Flutter 文件操作与网络请求实验室

本项目是《Flutter实战》第11章的代码复现，涵盖了 Dart/Flutter 中文件操作、网络请求、WebSocket 通信等核心功能。

## 📚 对应章节

本项目复现了《Flutter实战》书籍第11章的以下内容：

| 章节 | 内容 | 实验名称 |
|------|------|----------|
| 11.1 | 文件操作 | 实验一：文件操作 |
| 11.2 | HttpClient | 实验五：HttpClient |
| 11.3 | Dio HTTP请求 | 实验二：Dio HTTP请求 |
| 11.5 | WebSocket | 实验三：WebSocket |
| 11.7 | JSON转Model | 实验四：JSON转Model |

## 🧪 实验列表

### 实验一：文件操作

- 使用 `path_provider` 获取应用目录
- 使用 `dart:io` 进行本地文件读写
- 示例：计数器数据持久化

**首页截图：**
![首页](images/首页.png)

**代码截图：**
![实验一代码](images/code1.png)

**结果截图：**
![实验一结果](images/res1.png)

---

### 实验二：Dio HTTP请求

- 使用 Dio 库发送 GET/POST 请求
- 支持自定义请求头和请求体
- JSON 响应的解析与展示

**代码截图：**
![实验二代码](images/code2.png)

**结果截图：**
![实验二结果](images/res2.png)

---

### 实验三：WebSocket

- 实时双向通信
- 连接状态管理
- 消息发送与接收

**代码截图：**
![实验三代码](images/code3.png)

**结果截图：**
![实验三结果](images/res3.png)

---

### 实验四：JSON转Model

- JSON 字符串解析
- Model 类的 fromJson/toJson 实现
- JSON 序列化流程演示

**代码截图：**
![实验四代码](images/code4.png)

**结果截图：**
![实验四结果](images/res4.png)

---

### 实验五：HttpClient

- 原生 `dart:io` HttpClient 使用
- 自定义请求头
- 响应状态码和内容展示

**代码截图：**
![实验五代码](images/code5.png)

**结果截图：**
![实验五结果](images/res5.png)

---

## 🚀 运行项目

```bash
# 获取依赖
flutter pub get

# 运行应用
flutter run
```

## 📦 依赖库

- `path_provider`: 获取应用目录
- `dio`: HTTP 客户端
- `web_socket_channel`: WebSocket 通信

## 📁 项目结构

```
lib/
├── main.dart              # 应用入口和导航
├── file_operation_demo.dart   # 文件操作实验
├── http_client_demo.dart      # HttpClient 实验
├── dio_demo.dart              # Dio HTTP 实验
├── websocket_demo.dart        # WebSocket 实验
└── json_model_demo.dart       # JSON Model 实验

images/
├── code1.png  # 实验一代码截图
├── res1.png   # 实验一结果截图
├── code2.png  # 实验二代码截图
├── res2.png   # 实验二结果截图
├── code3.png  # 实验三代码截图
├── res3.png   # 实验三结果截图
├── code4.png  # 实验四代码截图
├── res4.png   # 实验四结果截图
├── code5.png  # 实验五代码截图
├── res5.png   # 实验五结果截图
└── 首页.png    # 项目首页截图
```

## 🎯 学习目标

通过本项目，你将掌握：

1. Flutter 中的文件存储方案
2. 不同的 HTTP 请求方式（原生 vs 库）
3. 实时通信技术 WebSocket
4. JSON 数据序列化与反序列化
