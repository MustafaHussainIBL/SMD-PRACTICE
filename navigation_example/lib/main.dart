import 'package:flutter/material.dart';

void main() {
  runApp(
    MaterialApp(
      initialRoute: '/',
      routes: {
        '/': (c) => const LoginPage(),
        '/detail': (c) => const DetailPage(),
      },

    )
  );
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: Scaffold(body: Center(child: Text('Hello World!'))),
    );
  }
}

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(title: Text('Login'),),
      body: Center(
        child: ElevatedButton(
          onPressed: (){
            Navigator.pushReplacement(
              context, 
              MaterialPageRoute(builder: (_) => const HomePage()),

            );
          }, 
          child: const Text('Login'),
        ),
      ),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(title: const Text('Home')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const DetailPage()),
                );
              },
              child: const Text('1. Push (no data)'),
            ),
            const SizedBox(height: 12,),

            ElevatedButton(
              onPressed: () async {
                final result = await Navigator.push<String>(
                  context,
                  MaterialPageRoute(builder: (_) => const DetailPage(title: 'Ali')),
                );
                if (!context.mounted) return;
                if (result != null){
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Detail returned: $result')),
                  );
                }
              }, 
              child: const Text('2. Push with data (Ali)'),
            ),
            const SizedBox(height: 12,),

            ElevatedButton(
              onPressed: () => Navigator.pushNamed(context, '/detail'), 
              child: const Text('3. Push by name'),
            ),
            const SizedBox(height: 12),

            OutlinedButton(
              onPressed: () {
                Navigator.pushReplacement(
                  context, 
                  MaterialPageRoute(builder: (_) => const LoginPage()), 
                  
                );
              }, 
              child: const Text('4. Logout (replace)'),
            ),
          ],
        ),
      ),
    );
  }
}


class DetailPage extends StatelessWidget {
  final String title;
  const DetailPage({super.key, this.title = 'No data passed'});

  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Detail screen: $title', style: const TextStyle(fontSize: 20)),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () => Navigator.pop(context, 'Hello from $title'), 
              child: const Text('Go back with a result'),
            ),
          ],
        ),
      ),
    );
  }
}