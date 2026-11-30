import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: Scaffold(body: Center(child: Login())),
    );
  }
}

class Login extends StatefulWidget {
  const Login({super.key});

  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  final _formKey = GlobalKey<FormState>();

  final _user = TextEditingController();
  final _pass = TextEditingController();

  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        children: [
          TextFormField(
            controller: _user,
            decoration: const InputDecoration(
              labelText: 'Email',
              border: OutlineInputBorder()
              ),
            validator: (value) {
              if (value==null || value.isEmpty) return 'Required';
              if (!value.contains('@')) return 'Invalid Email';
              return null;
            },
          ),
          TextFormField(
            controller: _pass,
            decoration: const InputDecoration(
              labelText: 'password',
              border: OutlineInputBorder()
            ),
            
          ),
          ElevatedButton(
            onPressed: () {
              if (_formKey.currentState!.validate()) {
                print('${_user.text} / ${_pass.text}');
              }
            },
            child: const Text('Submit'),
          )
        ],
        )
    );

  }
}