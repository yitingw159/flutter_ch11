import 'package:flutter/material.dart';
import 'package:dio/dio.dart';

class DioDemo extends StatefulWidget {
  const DioDemo({super.key});

  @override
  State<DioDemo> createState() => _DioDemoState();
}

class _DioDemoState extends State<DioDemo> {
  final Dio _dio = Dio();
  List<dynamic> _repos = [];
  bool _loading = false;
  String _error = '';
  String _selectedMethod = 'GET';

  final TextEditingController _urlController = TextEditingController(
    text: 'https://api.github.com/orgs/flutterchina/repos',
  );
  final TextEditingController _bodyController = TextEditingController(
    text: '{"key": "value"}',
  );

  @override
  void dispose() {
    _urlController.dispose();
    _bodyController.dispose();
    super.dispose();
  }

  Future<void> _fetchData() async {
    setState(() {
      _loading = true;
      _error = '';
      _repos = [];
    });

    try {
      Response response;
      if (_selectedMethod == 'GET') {
        response = await _dio.get(_urlController.text);
      } else {
        response = await _dio.post(
          _urlController.text,
          data: _bodyController.text,
        );
      }

      setState(() {
        if (response.data is List) {
          _repos = response.data;
        } else if (response.data is Map) {
          _repos = [response.data];
        }
      });
    } on DioException catch (e) {
      setState(() {
        _error = '请求失败: ${e.message}';
      });
    } catch (e) {
      setState(() {
        _error = '错误: $e';
      });
    } finally {
      setState(() {
        _loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('🌐 实验二：Dio HTTP请求'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Column(
        children: [
          _buildControlPanel(),
          const Divider(height: 1),
          Expanded(
            child: _loading
                ? const Center(child: CircularProgressIndicator())
                : _buildResult(),
          ),
        ],
      ),
    );
  }

  Widget _buildControlPanel() {
    return Container(
      padding: const EdgeInsets.all(16),
      color: Colors.grey[900],
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Text('方法: ', style: TextStyle(fontWeight: FontWeight.bold)),
              ChoiceChip(
                label: const Text('GET'),
                selected: _selectedMethod == 'GET',
                onSelected: (selected) {
                  if (selected) setState(() => _selectedMethod = 'GET');
                },
              ),
              const SizedBox(width: 8),
              ChoiceChip(
                label: const Text('POST'),
                selected: _selectedMethod == 'POST',
                onSelected: (selected) {
                  if (selected) setState(() => _selectedMethod = 'POST');
                },
              ),
            ],
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _urlController,
            decoration: const InputDecoration(
              labelText: 'URL',
              border: OutlineInputBorder(),
              isDense: true,
            ),
          ),
          if (_selectedMethod == 'POST') ...[
            const SizedBox(height: 12),
            TextField(
              controller: _bodyController,
              decoration: const InputDecoration(
                labelText: 'Request Body (JSON)',
                border: OutlineInputBorder(),
                isDense: true,
              ),
              maxLines: 3,
            ),
          ],
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: _loading ? null : _fetchData,
              icon: const Icon(Icons.send),
              label: const Text('发送请求'),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildResult() {
    if (_error.isNotEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.error_outline, size: 64, color: Colors.red[300]),
              const SizedBox(height: 16),
              Text(_error, textAlign: TextAlign.center),
            ],
          ),
        ),
      );
    }

    if (_repos.isEmpty) {
      return const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.cloud_queue, size: 64, color: Colors.grey),
            SizedBox(height: 16),
            Text('点击"发送请求"获取数据'),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: _repos.length,
      itemBuilder: (context, index) {
        final item = _repos[index];
        if (item is Map) {
          return Card(
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: Colors.green.withValues(alpha: 0.2),
                child: const Icon(Icons.folder, color: Colors.green),
              ),
              title: Text(item['full_name'] ?? item['name'] ?? 'Unknown'),
              subtitle: Text(
                item['description'] ?? item['html_url'] ?? '',
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              trailing: item['stargazers_count'] != null
                  ? Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.star, color: Colors.amber, size: 16),
                        Text(' ${item['stargazers_count']}'),
                      ],
                    )
                  : null,
            ),
          );
        }
        return ListTile(title: Text(item.toString()));
      },
    );
  }
}
