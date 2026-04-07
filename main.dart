import 'package:flutter/material.dart';

void main() {
  runApp(const SurgeProtectionApp());
}

class SurgeProtectionApp extends StatelessWidget {
  const SurgeProtectionApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Захист від перенапруг',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      home: const VoltageMonitorScreen(),
    );
  }
}

class VoltageMonitorScreen extends StatefulWidget {
  const VoltageMonitorScreen({super.key});

  @override
  State<VoltageMonitorScreen> createState() => _VoltageMonitorScreenState();
}

class _VoltageMonitorScreenState extends State<VoltageMonitorScreen> {
  final TextEditingController _voltageController = TextEditingController();

  String _statusMessage = 'Введіть значення напруги для перевірки';
  Color _statusColor = Colors.grey;

  void _checkVoltage() {
    final String inputText = _voltageController.text;
    final double? currentVoltage = double.tryParse(inputText);

    if (currentVoltage == null) {
      setState(() {
        _statusMessage = 'Помилка: введіть коректне число!';
        _statusColor = Colors.red;
      });
      return;
    }

    setState(() {
      if (currentVoltage >= 300) {
        _statusMessage = 'КРИТИЧНА ПЕРЕНАПРУГА ($currentVoltage В)!\nВідключення живлення!';
        _statusColor = Colors.red;
      } else if (currentVoltage > 250) {
        _statusMessage = 'Увага! Перенапруга ($currentVoltage В).\nАктивовано обмежувач.';
        _statusColor = Colors.orange;
      } else if (currentVoltage < 190) {
        _statusMessage = 'Попередження: Знижена напруга ($currentVoltage В).';
        _statusColor = Colors.amber.shade700;
      } else {
        _statusMessage = 'Напруга в нормі ($currentVoltage В).\nСистема працює стабільно.';
        _statusColor = Colors.green;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Моніторинг мережі (Вар. 28)'),
        backgroundColor: Colors.blueAccent,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Icon(Icons.electrical_services, size: 80, color: Colors.blueAccent),
            const SizedBox(height: 20),

            TextField(
              controller: _voltageController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Поточна напруга (Вольти)',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.bolt),
              ),
            ),
            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: _checkVoltage,
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 15),
                textStyle: const TextStyle(fontSize: 18),
              ),
              child: const Text('Перевірити стан'),
            ),
            const SizedBox(height: 40),

            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: _statusColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: _statusColor, width: 2),
              ),
              child: Text(
                _statusMessage,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: _statusColor,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}