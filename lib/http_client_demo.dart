import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';

class HttpClientDemo extends StatefulWidget {
  const HttpClientDemo({super.key});

  @override
  State<HttpClientDemo> createState() => _HttpClientDemoState();
}

class _HttpClientDemoState extends State<HttpClientDemo> {
  String _response = '';
  bool _loading = false;
  int _statusCode = 0;
  Map<String, String> _headers = {};
  final TextEditingController _urlController = TextEditingController(
    text: 'https://api.github.com',
  );

  @override
  void dispose() {
    _urlController.dispose();
    super.dispose();
  }

  Future<void> _fetchData() async {
    setState(() {
      _loading = true;
      _response = '';
      _statusCode = 0;
      _headers = {};
    });

    final httpClient = HttpClient();

    try {
      final uri = Uri.parse(_urlController.text);
      final request = await httpClient.getUrl(uri);

      request.headers.set('User-Agent', 'Flutter HttpClient Demo');

      final response = await request.close();

      setState(() {
        _statusCode = response.statusCode;
        _headers = {
          'content-type': response.headers.contentType?.toString() ?? '',
          'content-length': response.contentLength.toString(),
        };
      });

      final body = await response.transform(utf8.decoder).join();

      setState(() {
        try {
          final decoded = json.decode(body);
          _response = const JsonEncoder.withIndent('  ').convert(decoded);
        } catch (_) {
          _response = body;
        }
      });
    } catch (e) {
      setState(() {
        _response = '错误: $e';
      });
    } finally {
      httpClient.close();
      setState(() {
        _loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('🔗 实验五：HttpClient'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Column(
        children: [
          _buildInputPanel(),
          const Divider(height: 1),
          if (_statusCode > 0) _buildStatusLine(),
          Expanded(
            child: _loading
                ? const Center(child: CircularProgressIndicator())
                : _buildResponseView(),
          ),
        ],
      ),
    );
  }

  Widget _buildInputPanel() {
    return Container(
      padding: const EdgeInsets.all(16),
      color: Colors.grey[900],
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.teal.withValues(alpha: 0.3),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: const Text('GET', style: TextStyle(color: Colors.teal)),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: TextField(
                  controller: _urlController,
                  decoration: const InputDecoration(
                    hintText: '输入 URL',
                    border: OutlineInputBorder(),
                    isDense: true,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: _loading ? null : _fetchData,
              icon: const Icon(Icons.send),
              label: const Text('发送请求'),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            '使用 dart:io 原生 HttpClient',
            style: TextStyle(fontSize: 12, color: Colors.grey[500]),
          ),
        ],
      ),
    );
  }

  Widget _buildStatusLine() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      color: _statusCode == 200
          ? Colors.green.withValues(alpha: 0.2)
          : Colors.red.withValues(alpha: 0.2),
      child: Row(
        children: [
          Icon(
            _statusCode == 200 ? Icons.check_circle : Icons.error,
            color: _statusCode == 200 ? Colors.green : Colors.red,
            size: 18,
          ),
          const SizedBox(width: 8),
          Text(
            'Status: $_statusCode',
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          const Spacer(),
          if (_headers.isNotEmpty)
            Text(
              'Content-Type: ${_headers['content-type']}',
              style: TextStyle(fontSize: 12, color: Colors.grey[400]),
            ),
        ],
      ),
    );
  }

  Widget _buildResponseView() {
    if (_response.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.http, size: 64, color: Colors.grey[600]),
            const SizedBox(height: 16),
            Text(
              '点击"发送请求"获取数据',
              style: TextStyle(color: Colors.grey[500]),
            ),
          ],
        ),
      );
    }

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.code, color: Colors.cyan, size: 18),
              SizedBox(width: 8),
              Text(
                'Response Body',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.black,
              borderRadius: BorderRadius.circular(8),
            ),
            child: SelectableText(
              _response,
              style: const TextStyle(
                fontFamily: 'monospace',
                fontSize: 12,
                color: Colors.greenAccent,
              ),
            ),
          ),
          const SizedBox(height: 16),
          _buildCodeExplanation(),
        ],
      ),
    );
  }

  Widget _buildCodeExplanation() {
    return Card(
      color: Colors.grey[900],
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Row(
              children: [
                Icon(Icons.lightbulb_outline, color: Colors.amber),
                SizedBox(width: 8),
                Text(
                  'HttpClient 核心步骤',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              '1. 创建 HttpClient 实例\n'
              '2. 使用 getUrl/postUrl 创建请求\n'
              '3. 设置请求头 (headers.set)\n'
              '4. 调用 close() 发送请求\n'
              '5. 读取响应 (transform + join)\n'
              '6. 关闭 HttpClient',
              style: TextStyle(fontSize: 13, color: Colors.grey[400]),
            ),
          ],
        ),
      ),
    );
  }
}
