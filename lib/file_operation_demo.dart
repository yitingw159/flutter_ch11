import 'dart:io';
import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';

class FileOperationDemo extends StatefulWidget {
  const FileOperationDemo({super.key});

  @override
  State<FileOperationDemo> createState() => _FileOperationDemoState();
}

class _FileOperationDemoState extends State<FileOperationDemo> {
  int _counter = 0;
  String _filePath = '';
  String _status = '等待操作...';

  @override
  void initState() {
    super.initState();
    _loadCounter();
  }

  Future<void> _loadCounter() async {
    try {
      final file = await _getLocalFile();
      _filePath = file.path;
      final contents = await file.readAsString();
      setState(() {
        _counter = int.parse(contents);
        _status = '从文件加载成功';
      });
    } catch (e) {
      setState(() {
        _status = '文件不存在，使用默认值 0';
      });
    }
  }

  Future<File> _getLocalFile() async {
    final dir = await getApplicationDocumentsDirectory();
    return File('${dir.path}/counter.txt');
  }

  Future<void> _incrementCounter() async {
    setState(() {
      _counter++;
      _status = '保存中...';
    });

    try {
      final file = await _getLocalFile();
      await file.writeAsString('$_counter');
      setState(() {
        _status = '已保存到文件';
      });
    } catch (e) {
      setState(() {
        _status = '保存失败: $e';
      });
    }
  }

  Future<void> _clearFile() async {
    try {
      final file = await _getLocalFile();
      if (await file.exists()) {
        await file.delete();
        setState(() {
          _counter = 0;
          _status = '文件已删除';
        });
      }
    } catch (e) {
      setState(() {
        _status = '删除失败: $e';
      });
    }
  }

  Future<void> _showPaths() async {
    final tempDir = await getTemporaryDirectory();
    final docDir = await getApplicationDocumentsDirectory();

    if (!mounted) return;
    
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('📁 应用目录'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildPathItem('临时目录', tempDir.path),
            const SizedBox(height: 12),
            _buildPathItem('文档目录', docDir.path),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('关闭'),
          ),
        ],
      ),
    );
  }

  Widget _buildPathItem(String label, String path) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.cyan,
          ),
        ),
        const SizedBox(height: 4),
        SelectableText(
          path,
          style: TextStyle(fontSize: 12, color: Colors.grey[400]),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('📁 实验一：文件操作'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        actions: [
          IconButton(
            icon: const Icon(Icons.folder_open),
            onPressed: _showPaths,
            tooltip: '查看目录',
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildInfoCard(),
            const SizedBox(height: 24),
            _buildCounterCard(),
            const Spacer(),
            _buildCodeExplanation(),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _incrementCounter,
        icon: const Icon(Icons.add),
        label: const Text('计数 +1'),
      ),
    );
  }

  Widget _buildInfoCard() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.info_outline, color: Colors.cyan[300]),
                const SizedBox(width: 8),
                const Text(
                  '核心知识点',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
              ],
            ),
            const SizedBox(height: 12),
            const Text('• getTemporaryDirectory() - 临时目录'),
            const Text('• getApplicationDocumentsDirectory() - 文档目录'),
            const Text('• File.readAsString() - 读取文件'),
            const Text('• File.writeAsString() - 写入文件'),
          ],
        ),
      ),
    );
  }

  Widget _buildCounterCard() {
    return Card(
      color: Colors.deepPurple.withValues(alpha: 0.3),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            const Text(
              '计数器（持久化存储）',
              style: TextStyle(fontSize: 16, color: Colors.white70),
            ),
            const SizedBox(height: 16),
            Text(
              '$_counter',
              style: const TextStyle(
                fontSize: 72,
                fontWeight: FontWeight.bold,
                color: Colors.cyanAccent,
              ),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  _status.contains('成功') || _status.contains('保存')
                      ? Icons.check_circle
                      : Icons.info,
                  color: Colors.amber,
                  size: 16,
                ),
                const SizedBox(width: 8),
                Text(_status, style: const TextStyle(color: Colors.amber)),
              ],
            ),
            if (_filePath.isNotEmpty) ...[
              const SizedBox(height: 8),
              Text(
                '文件: counter.txt',
                style: TextStyle(fontSize: 12, color: Colors.grey[500]),
              ),
            ],
          ],
        ),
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
            const Text(
              '💡 代码要点',
              style: TextStyle(fontWeight: FontWeight.bold, color: Colors.cyan),
            ),
            const SizedBox(height: 8),
            Text(
              '1. 使用 path_provider 获取应用目录\n'
              '2. 使用 dart:io 的 File 类读写文件\n'
              '3. 应用重启后数据仍然保留',
              style: TextStyle(fontSize: 13, color: Colors.grey[400]),
            ),
            const SizedBox(height: 12),
            OutlinedButton.icon(
              onPressed: _clearFile,
              icon: const Icon(Icons.delete, size: 18),
              label: const Text('清除文件'),
              style: OutlinedButton.styleFrom(
                foregroundColor: Colors.red[300],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
