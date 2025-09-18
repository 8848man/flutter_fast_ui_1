import 'package:flutter/material.dart';
import 'package:flutter_fast_ui_1/async_loading/normal_screen.dart';
import 'package:flutter_fast_ui_1/async_loading/pre_paint_screen.dart';
import 'package:flutter_fast_ui_1/async_loading_clean/presentation/screens/normal_screen.dart';
import 'package:flutter_fast_ui_1/async_loading_clean/presentation/screens/pre_paint_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(title),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const AsyncScreen(),
                  ),
                );
              },
              child: const Text('Go to AsyncScreen'),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const PrePaintAsyncScreen(),
                  ),
                );
              },
              child: const Text('Go to PrePaintAsyncScreen'),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const AsyncScreenClean(),
                  ),
                );
              },
              child: const Text('Go to AsyncScreenClean'),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const PrePaintAsyncScreenClean(),
                  ),
                );
              },
              child: const Text('Go to PrePaintAsyncScreenClean'),
            ),
          ],
        ),
      ),
    );
  }
}
