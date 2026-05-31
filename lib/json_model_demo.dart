import 'package:flutter/material.dart';
import 'dart:convert';

class JsonModelDemo extends StatefulWidget {
  const JsonModelDemo({super.key});

  @override
  State<JsonModelDemo> createState() => _JsonModelDemoState();
}

class _JsonModelDemoState extends State<JsonModelDemo> {
  final String _jsonString = '''{
  "name": "张三",
  "email": "zhangsan@example.com",
  "age": 25,
  "skills": ["Flutter", "Dart", "Android"],
  "address": {
    "city": "北京",
    "street": "朝阳区xxx路"
  }
}''';

  late User _user;
  String _outputJson = '';

  @override
  void initState() {
    super.initState();
    _parseJson();
  }

  void _parseJson() {
    try {
      final Map<String, dynamic> jsonMap = json.decode(_jsonString);
      _user = User.fromJson(jsonMap);
      setState(() {
        _outputJson = const JsonEncoder.withIndent('  ').convert(_user.toJson());
      });
    } catch (e) {
      setState(() {
        _outputJson = '解析错误: $e';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('📦 实验四：JSON转Model'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildInfoCard(),
            const SizedBox(height: 16),
            _buildJsonCard('📥 输入 JSON', _jsonString, Colors.blue),
            const SizedBox(height: 16),
            _buildArrow(),
            const SizedBox(height: 16),
            _buildModelCard(),
            const SizedBox(height: 16),
            _buildArrow(),
            const SizedBox(height: 16),
            _buildJsonCard('📤 输出 JSON', _outputJson, Colors.green),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoCard() {
    return Card(
      color: Colors.purple.withValues(alpha: 0.2),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.info_outline, color: Colors.purple[300]),
                const SizedBox(width: 8),
                const Text(
                  'JSON 序列化流程',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
              ],
            ),
            const SizedBox(height: 12),
            const Text('1. JSON 字符串 → Map (json.decode)'),
            const Text('2. Map → Model 对象 (fromJson)'),
            const Text('3. Model 对象 → Map (toJson)'),
            const Text('4. Map → JSON 字符串 (json.encode)'),
          ],
        ),
      ),
    );
  }

  Widget _buildJsonCard(String title, String content, Color color) {
    return Card(
      color: Colors.grey[900],
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: color,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  title,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: color,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.black,
                borderRadius: BorderRadius.circular(8),
              ),
              child: SelectableText(
                content,
                style: const TextStyle(
                  fontFamily: 'monospace',
                  fontSize: 12,
                  color: Colors.cyanAccent,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildArrow() {
    return const Center(
      child: Icon(Icons.arrow_downward, color: Colors.amber, size: 32),
    );
  }

  Widget _buildModelCard() {
    return Card(
      color: Colors.orange.withValues(alpha: 0.2),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Row(
              children: [
                Icon(Icons.person, color: Colors.orange),
                SizedBox(width: 8),
                Text(
                  'User Model 对象',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ],
            ),
            const SizedBox(height: 16),
            _buildFieldRow('name', _user.name),
            _buildFieldRow('email', _user.email),
            _buildFieldRow('age', '${_user.age}'),
            _buildFieldRow('skills', _user.skills.join(', ')),
            _buildFieldRow('address.city', _user.address.city),
            _buildFieldRow('address.street', _user.address.street),
          ],
        ),
      ),
    );
  }

  Widget _buildFieldRow(String field, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 100,
            child: Text(
              '$field:',
              style: TextStyle(color: Colors.grey[400], fontSize: 13),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.cyanAccent,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class User {
  final String name;
  final String email;
  final int age;
  final List<String> skills;
  final Address address;

  User({
    required this.name,
    required this.email,
    required this.age,
    required this.skills,
    required this.address,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      name: json['name'] as String,
      email: json['email'] as String,
      age: json['age'] as int,
      skills: List<String>.from(json['skills'] as List),
      address: Address.fromJson(json['address'] as Map<String, dynamic>),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'email': email,
      'age': age,
      'skills': skills,
      'address': address.toJson(),
    };
  }
}

class Address {
  final String city;
  final String street;

  Address({required this.city, required this.street});

  factory Address.fromJson(Map<String, dynamic> json) {
    return Address(
      city: json['city'] as String,
      street: json['street'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'city': city,
      'street': street,
    };
  }
}
