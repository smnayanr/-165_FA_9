import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.blueGrey,
          title: const Text(
            'Column and Row Layout',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          centerTitle: true,
        ),
        body: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                buildBox(Colors.red, '1'),
                SizedBox(width: 20),
                buildBox(Colors.green, '2'),
                SizedBox(width: 20),
                buildBox(Colors.blue, '3'),
              ],
            ),
            SizedBox(height: 30),

            Container(
              width: 250,
              height: 80,
              color: Colors.orange,
              alignment: Alignment.center,
              child: const Text(
                'Large Container',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
            ),
            SizedBox(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                buildBox(Colors.purple, 'Left', isText: true),
                SizedBox(width: 20),
                buildBox(Colors.teal, 'Right', isText: true),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget buildBox(Color color, String text, {bool isText = false}) {
    return Container(
      width: 60,
      height: 60,
      color: color,
      alignment: Alignment.center,
      child: Text(
        text,
        style: TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
          fontSize: isText ? 14 : 20,
        ),
      ),
    );
  }
}
