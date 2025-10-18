import 'package:flutter/material.dart';

void main() {
  runApp(const TrafficLightApp());
}

class TrafficLightApp extends StatelessWidget {
  const TrafficLightApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Traffic Light Animation',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.deepPurple),
      home: const TrafficLightPage(),
    );
  }
}

class TrafficLightPage extends StatefulWidget {
  const TrafficLightPage({super.key});

  @override
  State<TrafficLightPage> createState() => _TrafficLightPageState();
}

class _TrafficLightPageState extends State<TrafficLightPage> {
  int currentLight = 0; // 0 = Red, 1 = Yellow, 2 = Green

  void _changeLight() {
    setState(() {
      currentLight = (currentLight + 1) % 3;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Traffic Light Animation")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedOpacity(
              opacity: currentLight == 0 ? 1.0 : 0.3,
              duration: const Duration(seconds: 1),
              child: _buildLight(Colors.red),
            ),
            const SizedBox(height: 20),
            AnimatedOpacity(
              opacity: currentLight == 1 ? 1.0 : 0.3,
              duration: const Duration(seconds: 1),
              child: _buildLight(Colors.yellow),
            ),
            const SizedBox(height: 20),
            AnimatedOpacity(
              opacity: currentLight == 2 ? 1.0 : 0.3,
              duration: const Duration(seconds: 1),
              child: _buildLight(Colors.green),
            ),
            const SizedBox(height: 40),
            ElevatedButton(
              onPressed: _changeLight,
              child: const Text("เปลี่ยนไฟ"),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLight(Color color) {
    return Container(
      width: 80,
      height: 80,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.5),
            blurRadius: 30,
            spreadRadius: 5,
          ),
        ],
      ),
    );
  }
}
