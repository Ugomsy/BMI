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
      theme: ThemeData.dark(),
      home: const BMIScreen(),
    );
  }
}

class BMIScreen extends StatefulWidget {
  const BMIScreen({super.key});

  @override
  State<BMIScreen> createState() => _BMIScreenState();
}

class _BMIScreenState extends State<BMIScreen> {
  double height = 170;
  double weight = 70;
  String result = '';
  String selectedGender = '';
  int age = 20;
  String message = 'Enter your height and weight';

  void calculateBMI() {
    double heightInMeters = height / 100;
    double bmi = weight / (heightInMeters * heightInMeters);

    String msg;
    if (bmi < 18.5) {
      msg = 'Underweight';
    } else if (bmi < 25) {
      msg = 'Normal - Good job!';
    } else if (bmi < 30) {
      msg = 'Overweight';
    } else {
      msg = 'Obese';
    }

    setState(() {
      result = 'Your BMI is ${bmi.toStringAsFixed(1)}';
      message = msg;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('BMI Calculator'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
  mainAxisAlignment: MainAxisAlignment.center,
  children: [
    ElevatedButton(
      onPressed: () { setState(() { selectedGender = 'MALE'; }); },
      child: const Text('MALE'),
    ),
    const SizedBox(width: 20),
    ElevatedButton(
      onPressed: () { setState(() { selectedGender = 'FEMALE'; }); },
      child: const Text('FEMALE'),
    ),
  ],
),
            Text(
              'Height: ${height.toInt()} cm',
              style: const TextStyle(fontSize: 22),
            ),
            Slider(
              value: height,
              min: 100,
              max: 220,
              onChanged: (value) {
                setState(() {
                  height = value;
                });
              },
            ),
            const SizedBox(height: 20),
            Text(
              'Weight: ${weight.toInt()} kg',
              style: const TextStyle(fontSize: 22),
            ),
            Slider(
              value: weight,
              min: 30,
              max: 150,
              onChanged: (value) {
                setState(() {
                  weight = value;
                });
              },
            ),
            const SizedBox(height: 30),
            Text('Age: $age', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
Row(
  mainAxisAlignment: MainAxisAlignment.center,
  children: [
    ElevatedButton(
      onPressed: () { setState(() { if (age > 1) age--; }); },
      child: const Text('-'),
    ),
    const SizedBox(width: 20),
    Text('$age', style: const TextStyle(fontSize: 20)),
    const SizedBox(width: 20),
    ElevatedButton(
      onPressed: () { setState(() { age++; }); },
      child: const Text('+'),
    ),
  ],
),
const SizedBox(height: 20),
            ElevatedButton(
              onPressed: calculateBMI,
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(
                    horizontal: 50, vertical: 15),
              ),
              child: const Text(
                'CALCULATE',
                style: TextStyle(fontSize: 20),
              ),
            ),
            const SizedBox(height: 30),
            Text(
              result,
              style: const TextStyle(
                  fontSize: 26, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 10),
            Text(
              message,
              style: const TextStyle(fontSize: 20),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}