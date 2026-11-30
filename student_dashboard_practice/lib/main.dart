import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'Student Portal',
      home: StudentPage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class StudentPage extends StatelessWidget {
  const StudentPage({super.key});


  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text(
          'My Dashboard',
          style: TextStyle(
            fontSize: 25,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        
      ),
      body: Container(
        decoration: BoxDecoration(
          color: Color(0xFFF7F2FA)
        ),
        child: Column(
        
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            padding: EdgeInsets.all(10),
            margin: EdgeInsetsGeometry.all(15),
            decoration: BoxDecoration(
              color: Colors.blue,
              borderRadius: BorderRadius.circular(20)
            ),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 30,
                  child: Icon(
                    Icons.person,
                    size: 20.0,
                    color: Colors.lightBlueAccent,
                  ),
                ),
                Padding(
                    padding: EdgeInsetsGeometry.symmetric(horizontal: 10),

                    child: Container(
                      padding: EdgeInsets.symmetric(horizontal: 15),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                            Text(
                              'Mustafa',
                              style: TextStyle(
                                fontSize: 25,
                                fontWeight: FontWeight.bold,
                                color: Colors.white
                                ),
                            ),

                            Text(
                              'Final Year Student',
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                                color: Colors.white
                              ),
                            )
                    
                         ],
                      ),
                    )
                  
                  ),
                  Spacer(),
                  IconButton(
                    onPressed: () {}, 
                    icon: Icon(Icons.star),
                    iconSize: 40,
                    color: Colors.white,
                    
                  ),
              ],
            ),
          ),

          
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,

            children: [
              Expanded(
                flex: 1,
                child: Row(
                  
                  children: [
                    CircleAvatar(
                      radius: 20,
                      child: const Text(
                        '1',
                        style: TextStyle(
                          color: Colors.blue,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                    )
                  ],
                ),
              )
            ],
          ),
          
          
        ],
      ),
      )
    );
  }
}
