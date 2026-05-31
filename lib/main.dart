import 'package:flutter/material.dart';
import 'file_operation_demo.dart';
import 'dio_demo.dart';
import 'websocket_demo.dart';
import 'json_model_demo.dart';
import 'http_client_demo.dart';

void main() {
  runApp(const NetworkLabApp());
}

class NetworkLabApp extends StatelessWidget {
  const NetworkLabApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '文件操作与网络请求实验室',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('📁 文件操作与网络请求实验室'),
        centerTitle: true,
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildExperimentCard(
            context,
            icon: '📁',
            title: '实验一：文件操作',
            subtitle: 'path_provider + dart:io 实现本地存储',
            color: Colors.blue,
            onTap: () => _navigateTo(context, const FileOperationDemo()),
          ),
          const SizedBox(height: 12),
          _buildExperimentCard(
            context,
            icon: '🌐',
            title: '实验二：Dio HTTP请求',
            subtitle: '使用 dio 库进行 GET/POST 请求',
            color: Colors.green,
            onTap: () => _navigateTo(context, const DioDemo()),
          ),
          const SizedBox(height: 12),
          _buildExperimentCard(
            context,
            icon: '🔌',
            title: '实验三：WebSocket',
            subtitle: '实时双向通信',
            color: Colors.orange,
            onTap: () => _navigateTo(context, const WebSocketDemo()),
          ),
          const SizedBox(height: 12),
          _buildExperimentCard(
            context,
            icon: '📦',
            title: '实验四：JSON转Model',
            subtitle: 'json_serializable 自动生成序列化代码',
            color: Colors.purple,
            onTap: () => _navigateTo(context, const JsonModelDemo()),
          ),
          const SizedBox(height: 12),
          _buildExperimentCard(
            context,
            icon: '🔗',
            title: '实验五：HttpClient',
            subtitle: '原生 HTTP 请求',
            color: Colors.teal,
            onTap: () => _navigateTo(context, const HttpClientDemo()),
          ),
        ],
      ),
    );
  }

  Widget _buildExperimentCard(
    BuildContext context, {
    required String icon,
    required String title,
    required String subtitle,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.all(20),
          child: Row(
            children: [
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Center(
                  child: Text(icon, style: const TextStyle(fontSize: 28)),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey[400],
                      ),
                    ),
                  ],
                ),
              ),
              Icon(Icons.chevron_right, color: color),
            ],
          ),
        ),
      ),
    );
  }

  void _navigateTo(BuildContext context, Widget page) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => page),
    );
  }
}
