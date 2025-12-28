import 'package:flutter/material.dart';

class ScheduleScreen extends StatelessWidget {
  final List<Map<String, String>> lessons = [
    {"time": "08:30", "subject": "Matematika", "room": "204-xona"},
    {"time": "09:20", "subject": "O'zbek tili", "room": "105-xona"},
    {"time": "10:10", "subject": "Informatika", "room": "Lab-1"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Dars Jadvali")),
      body: ListView.builder(
        padding: EdgeInsets.all(16),
        itemCount: lessons.length,
        itemBuilder: (context, index) {
          return Card(
            elevation: 3,
            margin: EdgeInsets.only(bottom: 12),
            child: ListTile(
              leading: Icon(Icons.access_time, color: Colors.blue),
              title: Text(lessons[index]['subject']!, style: TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text(lessons[index]['room']!),
              trailing: Text(lessons[index]['time']!, style: TextStyle(color: Colors.grey)),
            ),
          );
        },
      ),
    );
  }
}