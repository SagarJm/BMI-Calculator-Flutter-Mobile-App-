import 'package:flutter/material.dart';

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
      ),
      home: const MyHomePage(title: 'BMI APP '),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  var wtController = TextEditingController();
  var ftController = TextEditingController();
  var inController = TextEditingController();

  var result = "";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.title)),

      body: Center(
        child: Container(
          width: 300,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'BMI',
                style: TextStyle(fontSize: 34, fontWeight: FontWeight.w700),
              ),
              TextField(
                controller: wtController,
                decoration: InputDecoration(
                  label: Text('Enter you Weight in Kgs'),
                  prefixIcon: Icon(Icons.line_weight),
                ),
                keyboardType: TextInputType.number,
              ),
              SizedBox(height: 11),
              TextField(
                controller: ftController,
                decoration: InputDecoration(
                  label: Text('Enter you Height in fts'),
                  prefixIcon: Icon(Icons.height),
                ),

                keyboardType: TextInputType.number,
              ),

              SizedBox(height: 11),
              TextField(
                controller: inController,
                decoration: InputDecoration(
                  label: Text('Enter you Height in Inches'),
                  prefixIcon: Icon(Icons.height),
                ),

                keyboardType: TextInputType.number,
              ),
              SizedBox(height: 16),
              ElevatedButton(
                onPressed: () {
                  var wtText = wtController.text.trim();
                  var ftText = ftController.text.trim();
                  var inchText = inController.text.trim();

                  if (wtText.isNotEmpty && ftText.isNotEmpty && inchText.isNotEmpty) {
                    var wt = int.parse(wtText);
                    var ft = int.parse(ftText);
                    var inch = int.parse(inchText);

                    // Convert height to meters
                    var tInch = (ft * 12) + inch;
                    var tCm = tInch * 2.54;
                    var tM = tCm / 100;

                    // BMI formula
                    var bmi = wt / (tM * tM);

                    String msg = "";
                    if (bmi > 25) {
                      msg = "You are Overweight 😟";
                    } else if (bmi < 18) {
                      msg = "You are Underweight 😥";
                    } else {
                      msg = "You are Healthy 🎉";
                    }

                    setState(() {
                      result = "Your BMI is: ${bmi.toStringAsFixed(2)}\n$msg";
                    });
                  } else {
                    setState(() {
                      result = "⚠️ Please fill all the fields!";
                    });
                  }
                },
                child: Text('Calculate'),
              ),

              Text('$result',style: TextStyle(fontSize: 16),),
            ],
          ),
        ),
      ),
    );
  }
}
