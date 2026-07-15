import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'BMI Calculator',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        useMaterial3: true,
      ),
      home: const BmiCalculatorPage(),
    );
  }
}

class BmiCalculatorPage extends StatefulWidget {
  const BmiCalculatorPage({super.key});

  @override
  State<BmiCalculatorPage> createState() => _BmiCalculatorPageState();
}

class _BmiCalculatorPageState extends State<BmiCalculatorPage> {
  final TextEditingController heightController = TextEditingController();
  final TextEditingController weightController = TextEditingController();

  String resultText = 'Enter your height and weight';
  String categoryText = '';

  void calculateBmi() {
    double heightCm = double.tryParse(heightController.text) ?? 0;
    double weightKg = double.tryParse(weightController.text) ?? 0;

    if (heightCm <= 0 || weightKg <= 0) {
      setState(() {
        resultText = 'Please enter valid numbers';
        categoryText = '';
      });
      return;
    }

    double heightMeter = heightCm / 100;
    double bmi = weightKg / (heightMeter * heightMeter);

    String category;

    if (bmi < 18.5) {
      category = 'Underweight';
    } else if (bmi < 25) {
      category = 'Normal weight';
    } else if (bmi < 30) {
      category = 'Overweight';
    } else {
      category = 'Obese';
    }

    setState(() {
      resultText = 'Your BMI is ${bmi.toStringAsFixed(1)}';
      categoryText = category;
    });
  }

  void clearValues() {
    heightController.clear();
    weightController.clear();

    setState(() {
      resultText = 'Enter your height and weight';
      categoryText = '';
    });
  }

  @override
  void dispose() {
    heightController.dispose();
    weightController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(centerTitle: true, title: const Text('BMI Calculator')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Icon(Icons.monitor_weight, size: 80, color: Colors.teal),
            const SizedBox(height: 24),
            TextField(
              controller: heightController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                labelText: 'Height',
                hintText: 'Enter height in cm',
                prefixIcon: Icon(Icons.height),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: weightController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                labelText: 'Weight',
                hintText: 'Enter weight in kg',
                prefixIcon: Icon(Icons.fitness_center),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: calculateBmi,
              child: const Text('Calculate BMI'),
            ),
            TextButton(onPressed: clearValues, child: const Text('Clear')),
            const SizedBox(height: 24),
            Text(
              resultText,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              categoryText,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 20, color: Colors.teal),
            ),
          ],
        ),
      ),
    );
  }
}
