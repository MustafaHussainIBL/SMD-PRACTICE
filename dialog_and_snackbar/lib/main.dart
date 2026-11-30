import 'dart:math';

import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: Scaffold(body: Center(child: DemoPage())),
    );
  }
}

class DemoPage extends StatelessWidget {
  const DemoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Dialog and Snackbar Example',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          
          )
      ),

      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ElevatedButton(
              onPressed: () {
                showDialog(
                  context: context, 
                  builder: (ctx) => AlertDialog(
                    title: const Text('Delete?'),
                    content: const Text('This connot be undone'),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(ctx), 
                        child: const Text('Cancel'),
                      ),
                      TextButton(
                        onPressed: () {
                          Navigator.pop(ctx);
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Deleted'))
                          );
                        } , 
                        child: const Text('OK'),
                      )
                    ],
                  ),
                );
                
              },
              child: const Text('Show dialog'),
            ),
            SizedBox(height: 16,),

            ElevatedButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Saved'),),
                );
              },
              child: const Text('Show Snackbar'),
            )
          ],
        ),
      ),


    );
  }  
}
