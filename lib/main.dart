import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Rocket Launch Controller',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: CounterWidget(),
    );
  }
}

class CounterWidget extends StatefulWidget {
  @override
  _CounterWidgetState createState() => _CounterWidgetState();
}

class _CounterWidgetState extends State<CounterWidget> {
  int _counter = 0;
  bool _hasLaunched = false;

  Color _getStatusColor() {
    if (_counter == 0) {
      return Colors.red;
    } else if (_counter <= 50) {
      return Colors.orange;
    } else {
      return Colors.green;
    }
  }

  void _ignite() {
    if (_counter < 100) {
      setState(() {
        _counter++;
      });

      if (_counter == 100 && !_hasLaunched) {
        _hasLaunched = true;
        _showLaunchDialog();
      }
    }
  }

  void _decrement() {
    if (_counter > 0) {
      setState(() {
        _counter--;
      });
    }
  }

  void _reset() {
    setState(() {
      _counter = 0;
      _hasLaunched = false;
    });
  }

  void _showLaunchDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("🚀 LIFTOFF!"),
        content: const Text("Launch Successful! Mission Accomplished!"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Close"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Rocket Launch Controller')),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(
            child: Container(
              padding: const EdgeInsets.all(20),
              child: Text(
                _counter == 100 ? "LIFTOFF!" : "$_counter",
                style: TextStyle(
                  fontSize: 50,
                  fontWeight: FontWeight.bold,
                  color: _getStatusColor(),
                ),
              ),
            ),
          ),

          Slider(
            min: 0,
            max: 100,
            value: _counter.toDouble(),
            onChanged: (double value) {
              setState(() {
                _counter = value.toInt();
              });

              if (_counter == 100 && !_hasLaunched) {
                _hasLaunched = true;
                _showLaunchDialog();
              }
            },
            activeColor: Colors.blue,
            inactiveColor: Colors.red,
          ),

          const SizedBox(height: 20),

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton(onPressed: _ignite, child: const Text("Ignite")),
              const SizedBox(width: 10),
              ElevatedButton(
                onPressed: _decrement,
                child: const Text("Decrement"),
              ),
              const SizedBox(width: 10),
              ElevatedButton(
                onPressed: _reset,
                style: ElevatedButton.styleFrom(backgroundColor: Colors.grey),
                child: const Text("Reset"),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
