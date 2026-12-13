import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Temperature Converter',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: TemperatureConverter(),
    );
  }
}

class TemperatureConverter extends StatefulWidget {
  @override
  State<TemperatureConverter> createState() => _TemperatureConverterState();
}

class _TemperatureConverterState extends State<TemperatureConverter> {
  TextEditingController temperatureController = TextEditingController();

  String conversionType = 'Celsius to Fahrenheit';

  String result = '';

  String? errorMessage;

  void calculateTemperature() {
    String input = temperatureController.text.trim();

    if (input.isEmpty) {
      setState(() {
        errorMessage = 'Please enter a temperature';
        result = '';
      });
      return;
    }

    double? temperature = double.tryParse(input);

    if (temperature == null) {
      setState(() {
        errorMessage = 'Please enter a valid number';
        result = '';
      });
      return;
    }

    double convertedTemperature;

    if (conversionType == 'Celsius to Fahrenheit') {
      convertedTemperature = (temperature * 9 / 5) + 32;
    } else {
      convertedTemperature = (temperature - 32) * 5 / 9;
    }

    setState(() {
      errorMessage = null;

      if (conversionType == 'Celsius to Fahrenheit') {
        result = '${convertedTemperature.toStringAsFixed(2)} °F';
      } else {
        result = '${convertedTemperature.toStringAsFixed(2)} °C';
      }
    });
  }

  @override
  void dispose() {
    temperatureController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Temperature Converter'), centerTitle: true),

      body: Padding(
        padding: EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Temperature', style: TextStyle(fontSize: 16)),

            SizedBox(height: 10),

            TextField(
              controller: temperatureController,
              keyboardType: TextInputType.numberWithOptions(
                decimal: true,
                signed: true,
              ),
              decoration: InputDecoration(
                hintText: 'Enter temperature',
                border: OutlineInputBorder(),
                errorText: errorMessage,
              ),
            ),

            SizedBox(height: 20),

            Text('Conversion Type', style: TextStyle(fontSize: 16)),

            SizedBox(height: 10),

            DropdownButtonFormField<String>(
              value: conversionType,
              decoration: InputDecoration(border: OutlineInputBorder()),
              items: [
                DropdownMenuItem(
                  value: 'Celsius to Fahrenheit',
                  child: Text('Celsius to Fahrenheit'),
                ),
                DropdownMenuItem(
                  value: 'Fahrenheit to Celsius',
                  child: Text('Fahrenheit to Celsius'),
                ),
              ],
              onChanged: (value) {
                setState(() {
                  conversionType = value!;
                  result = '';
                });
              },
            ),

            SizedBox(height: 30),

            Text(
              'Result',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            SizedBox(height: 10),

            Container(
              width: double.infinity,
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.blue.shade50,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                result.isEmpty ? 'Result will appear here' : result,
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.blue,
                ),
              ),
            ),

            SizedBox(height: 25),

            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: calculateTemperature,
                child: Text('Convert', style: TextStyle(fontSize: 18)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
