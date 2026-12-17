import 'package:flutter/material.dart';

void main() {
  print('start');
  runApp(const ShopLiteApp());
}

// Аппын үндсэн тохиргоо
class ShopLiteApp extends StatelessWidget {
  const ShopLiteApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ShopLite',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: Colors.indigo),
      home: const MyHomePage(),
    );
  }
}

// Сагсны дэлгэц
class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _count = 0;

  // Сагсанд бараа нэмэх
  void _incrementCounter() {
    if (_count < 10) {
      setState(() {
        _count++;
      });
    }
  }

  // Сагснаас бараа хасах
  void _decrementCounter() {
    if (_count > 0) {
      setState(() {
        _count--;
      });
    }
  }

  // Сагсыг хоослох
  void _resetCounter() {
    setState(() {
      _count = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('ShopLite — Сагс'),
        actions: [
          IconButton(
            onPressed: _resetCounter,
            icon: const Icon(Icons.refresh),
            tooltip: 'Сагсыг хоослох',
          ),
        ],
      ),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('Сагсанд байгаа бараа:'),
            const SizedBox(height: 12),

            Text('$_count', style: Theme.of(context).textTheme.headlineMedium),

            // Тоо 10 хүрсэн үед анхааруулга харуулна
            if (_count >= 10)
              Text(
                'Нэг удаад 10-аас олон бараа захиалах боломжгүй',
                style: TextStyle(color: Theme.of(context).colorScheme.error),
                textAlign: TextAlign.center,
              ),
          ],
        ),
      ),

      // Хасах болон нэмэх товч
      floatingActionButton: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          FloatingActionButton(
            heroTag: 'decrementButton',
            onPressed: _count > 0 ? _decrementCounter : null,
            tooltip: 'Хасах',
            child: const Icon(Icons.remove),
          ),
          const SizedBox(height: 12),
          FloatingActionButton(
            heroTag: 'incrementButton',
            onPressed: _count < 10 ? _incrementCounter : null,
            tooltip: 'Нэмэх',
            child: const Icon(Icons.add),
          ),
        ],
      ),
    );
  }
}
