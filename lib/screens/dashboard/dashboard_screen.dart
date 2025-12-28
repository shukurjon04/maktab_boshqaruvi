import 'package:flutter/material.dart';

class DashboardScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Maktab Ko'rsatkichlari", style: Theme.of(context).textTheme.headlineMedium),
            SizedBox(height: 20),
            Row(
              children: [
                _buildStatCard("O'quvchilar", "450 ta", Colors.orange),
                SizedBox(width: 15),
                _buildStatCard("O'rtacha baho", "4.2", Colors.green),
              ],
            ),
            SizedBox(height: 20),
            Text("Fanlar bo'yicha o'zlashtirish", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            // Bu yerda grafiklar yoki ro'yxat bo'lishi mumkin
          ],
        ),
      ),
    );
  }

  Widget _buildStatCard(String title, String value, Color color) {
    return Expanded(
      child: Container(
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(15),
          border: Border.all(color: color),
        ),
        child: Column(
          children: [
            Text(title, style: TextStyle(color: color)),
            Text(value, style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: color)),
          ],
        ),
      ),
    );
  }
}