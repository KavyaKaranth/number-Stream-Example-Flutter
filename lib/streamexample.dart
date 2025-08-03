import 'package:flutter/material.dart';

class StreamExample extends StatelessWidget {
  StreamExample({super.key});

  final Stream<int> numberStream = Stream.periodic(
    Duration(seconds: 5),
    (count) => count,
  ).take(10); // Emits numbers from 0 to 9

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100], // Light background
      appBar: AppBar(
        title: Text('Number Stream Example'),
        backgroundColor: Colors.teal,
      ),
      body: Center(
        child: Container(
          padding: EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.black26,
                blurRadius: 8,
                offset: Offset(0, 4),
              ),
            ],
          ),
          child: StreamBuilder<int>(
            stream: numberStream,
            builder: (context, asyncSnapshot) {
              if (asyncSnapshot.connectionState == ConnectionState.waiting) {
                return CircularProgressIndicator(color: Colors.teal);
              } else if (asyncSnapshot.hasData) {
                return Text(
                  "Current Number: ${asyncSnapshot.data}",
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: Colors.teal[800],
                  ),
                );
              } else {
                return Text(
                  "Stream Ended",
                  style: TextStyle(
                    fontSize: 24,
                    fontStyle: FontStyle.italic,
                    color: Colors.redAccent,
                  ),
                );
              }
            },
          ),
        ),
      ),
    );
  }
}
