import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Demo',
      // 1. Modern way to define a blue theme in Material 3
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: Scaffold(
        appBar: AppBar(
          // 2. Optional: Explicit background color if you want a solid blue bar
          backgroundColor: Colors.blue, 
          // 3. Changed text color to white for contrast against the blue background
          title: const Text(
            'Demo App', 
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          ),
        ),
        body: const Center(
          child: CounterPage(),
        ),
      ),
    );
  }
}

class CounterPage extends StatefulWidget {
  const CounterPage({super.key});

  @override
  State<CounterPage> createState () => _CounterPageState();
}

class _CounterPageState extends State<CounterPage> {
  int _count = 0;

  void _increment() {
    setState(() {
      _count++;
    });
  }
  void _decrement(){
    setState(() {
      _count--;
    });
  }

  @override
  Widget build(BuildContext context){
    return Scaffold(
      body:Center(child:  Column(mainAxisAlignment: MainAxisAlignment.center, children: [Center(child: Text('$_count', style: const TextStyle(fontSize: 40),),),
      Center(child:  Row(mainAxisAlignment: MainAxisAlignment.center, crossAxisAlignment: CrossAxisAlignment.center, children: [ElevatedButton(onPressed: _increment, child: const Icon(Icons.add), style: ElevatedButton.styleFrom(backgroundColor: Colors.teal, foregroundColor: Colors.white),),
                      ElevatedButton(onPressed: _decrement, child: const Icon(Icons.remove), style: ElevatedButton.styleFrom(backgroundColor: Colors.red, foregroundColor: Colors.white),),],),
      ),
      ],)
      )
    );
  }
}