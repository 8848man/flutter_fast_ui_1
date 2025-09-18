import 'package:flutter/material.dart';
import 'package:flutter_fast_ui_1/async_loading_clean/domain/entities/interact_entity.dart';
import 'package:flutter_fast_ui_1/async_loading_clean/domain/usecases/interact_server_usecase.dart';
import 'package:flutter_fast_ui_1/async_loading_clean/domain/usecases/interact_server_usecase_impl.dart';

class AsyncScreenClean extends StatefulWidget {
  const AsyncScreenClean({super.key});

  @override
  State<AsyncScreenClean> createState() => _AsyncScreenCleanState();
}

class _AsyncScreenCleanState extends State<AsyncScreenClean> {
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

    final InteractServerUsecase interactServerUsecase =
        InteractServerUsecaseImpl();
    final InteractEntity eData =
        InteractEntity(dataString: data, duration: duration);

    final InteractEntity sData = await interactServerUsecase.exicute(eData);

    setState(() {
      receivedData = sData.dataString;
      receivedDuration = sData.duration;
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
              Text('받은 Data: $receivedData'),
              Text('받은 Duration: $receivedDuration'),
            ],
          ],
        ),
      ),
    );
  }
}
