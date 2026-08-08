import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Login'),
        ),
        body: Center(
          child: Column(
            children: [
              const MyWidget(title: 'Hello, Flutter! tôi là Minh Hiện đã vào rồi đây'),
              const MyWidget2(title2: 'Hello, Flutter! tôi là Minh Hiện đã vào rồi đây 1'),

              RichText(
                text: const TextSpan(
                  children: [
                    WidgetSpan(
                      child: MyWidget(title: 'Hello chữ đầu'),
                    ),
                    TextSpan(
                      text: 'Flutter!',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.green,
                      ),
                    ),
                  ],
                  
                ),
              ),
            ],
          ),
        ),
      ),     
    );      
  }
}

class MyWidget extends StatelessWidget {
  final String title;
  const MyWidget({super.key, required this.title});
  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      maxLines: 5,
      style: GoogleFonts.roboto(
        textStyle: const TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.bold,
          color: Colors.blue,
        ),
      )
    );
  }
}

class MyWidget2 extends StatelessWidget {
  final String title2;
  const MyWidget2({super.key, required this.title2});
  @override
  Widget build(BuildContext context) {
    return Text(
      title2  ,
      maxLines: 5,
      style: GoogleFonts.roboto(
        textStyle: const TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.bold,
          color: Colors.red,
        ),
      )
    );
  }
}

