import 'package:flutter/material.dart';
import 'package:web_socket_channel/web_socket_channel.dart';

class WebSocketDemo extends StatefulWidget {
  const WebSocketDemo({super.key});

  @override
  State<WebSocketDemo> createState() => _WebSocketDemoState();
}

class _WebSocketDemoState extends State<WebSocketDemo> {
  final TextEditingController _controller = TextEditingController();
  WebSocketChannel? _channel;
  final List<String> _messages = [];
  bool _connected = false;
  String _serverUrl = 'wss://echo.websocket.events';

  @override
  void initState() {
    super.initState();
    _connect();
  }

  void _connect() {
    setState(() {
      _connected = false;
      _messages.clear();
      _messages.add('🔌 正在连接 $_serverUrl ...');
    });

    try {
      _channel = WebSocketChannel.connect(Uri.parse(_serverUrl));
      setState(() {
        _connected = true;
        _messages.add('✅ 连接成功！');
      });

      _channel!.stream.listen(
        (message) {
          setState(() {
            _messages.add('📥 收到: $message');
          });
        },
        onError: (error) {
          setState(() {
            _connected = false;
            _messages.add('❌ 错误: $error');
          });
        },
        onDone: () {
          setState(() {
            _connected = false;
            _messages.add('🔌 连接已关闭');
          });
        },
      );
    } catch (e) {
      setState(() {
        _messages.add('❌ 连接失败: $e');
      });
    }
  }

  void _sendMessage() {
    if (_controller.text.isNotEmpty && _channel != null && _connected) {
      _channel!.sink.add(_controller.text);
      setState(() {
        _messages.add('📤 发送: ${_controller.text}');
      });
      _controller.clear();
    }
  }

  void _disconnect() {
    _channel?.sink.close();
    setState(() {
      _connected = false;
    });
  }

  @override
  void dispose() {
    _channel?.sink.close();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('🔌 实验三：WebSocket'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        actions: [
          IconButton(
            icon: Icon(_connected ? Icons.link : Icons.link_off),
            onPressed: _connected ? _disconnect : _connect,
            tooltip: _connected ? '断开连接' : '重新连接',
          ),
        ],
      ),
      body: Column(
        children: [
          _buildStatusCard(),
          Expanded(child: _buildMessageList()),
          _buildInputArea(),
        ],
      ),
    );
  }

  Widget _buildStatusCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      color: _connected
          ? Colors.green.withOpacity(0.2)
          : Colors.red.withOpacity(0.2),
      child: Row(
        children: [
          Container(
            width: 12,
            height: 12,
            decoration: BoxDecoration(
              color: _connected ? Colors.green : Colors.red,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 12),
          Text(
            _connected ? '已连接到 Echo 服务器' : '未连接',
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          const Spacer(),
          Text(
            _serverUrl,
            style: TextStyle(fontSize: 12, color: Colors.grey[400]),
          ),
        ],
      ),
    );
  }

  Widget _buildMessageList() {
    return Container(
      color: Colors.grey[900],
      child: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: _messages.length,
        itemBuilder: (context, index) {
          final msg = _messages[index];
          final isSent = msg.startsWith('📤');
          final isReceived = msg.startsWith('📥');
          final isSystem =
              msg.startsWith('🔌') ||
              msg.startsWith('✅') ||
              msg.startsWith('❌');

          return Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: isSent
                    ? Colors.blue.withOpacity(0.2)
                    : isReceived
                    ? Colors.green.withOpacity(0.2)
                    : Colors.grey.withOpacity(0.2),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                msg,
                style: TextStyle(
                  fontSize: 13,
                  color: isSystem ? Colors.amber : Colors.white,
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildInputArea() {
    return Container(
      padding: const EdgeInsets.all(16),
      color: Colors.grey[850],
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: _controller,
              decoration: const InputDecoration(
                hintText: '输入消息...',
                border: OutlineInputBorder(),
                isDense: true,
              ),
              onSubmitted: (_) => _sendMessage(),
            ),
          ),
          const SizedBox(width: 12),
          FloatingActionButton(
            onPressed: _connected ? _sendMessage : null,
            child: const Icon(Icons.send),
          ),
        ],
      ),
    );
  }
}
