import 'package:flutter/material.dart';

class AsyncScreen extends StatefulWidget {
  const AsyncScreen({super.key});

  @override
  State<AsyncScreen> createState() => _AsyncScreenState();
}

class _AsyncScreenState extends State<AsyncScreen> {
  final TextEditingController _dataController = TextEditingController();
  final TextEditingController _durationController = TextEditingController();

  String? receivedData;
  int? receivedDuration;

  Future<void> _sendData() async {
    final data = _dataController.text;
    final duration = int.tryParse(_durationController.text);

    if (data.isEmpty || duration == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('데이터와 duration을 올바르게 입력해주세요')),
      );
      return;
    }

    // 여기서는 단순히 입력값을 "받아온 값"처럼 보여줌
    // 실제로는 API 요청 → DTO 변환 → Entity 반환하는 구조로 교체 가능
    await Future.delayed(Duration(seconds: duration)); // async 시뮬레이션

    setState(() {
      receivedData = data;
      receivedDuration = duration;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('AsyncScreenClean'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              controller: _dataController,
              decoration: const InputDecoration(
                labelText: 'Data (String)',
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _durationController,
              decoration: const InputDecoration(
                labelText: 'Duration (int)',
              ),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _sendData,
              child: const Text('보내기'),
            ),
            const SizedBox(height: 20),
            if (receivedData != null && receivedDuration != null) ...[
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      border: Border.all(),
                      color: Colors.amber,
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text('받은 Data: $receivedData'),
                        Text('소요시간: $receivedDuration'),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
