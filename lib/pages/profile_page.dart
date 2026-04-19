import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xFFFDF6F0),
        elevation: 0,
        title: Text(
          "PROFILE",
          style: TextStyle(
            fontSize: 26,
            fontWeight: FontWeight.bold,
            color: Color(0xFF7D5A5A),
            letterSpacing: 2,
          ),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: 20),
            CircleAvatar(
              radius: 50,
              backgroundColor: Color(0xFFE8BDB8),
              child: Icon(Icons.person, size: 50, color: Colors.white),
            ),
            SizedBox(height: 16),
            Text(
              "AMRINDER",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Color(0xFF7D5A5A),
              ),
            ),
            SizedBox(height: 4),
            Text(
              "MUSIC LOVER",
              style: TextStyle(fontSize: 14, color: Colors.grey),
            ),
            SizedBox(height: 30),

            Center(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  statCard('3', 'SONGS'),
                  statCard('0', 'PLAYLISTS'),
                  statCard('12', 'LIKED'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

Widget statCard(String number, String label) {
  return Column(
    children: [
      Text(
        number,
        style: TextStyle(
          fontSize: 22,
          fontWeight: FontWeight.bold,
          color: Color(0xFF7D5A5A),
        ),
      ),
      Text(label, style: TextStyle(fontSize: 12, color: Colors.grey)),
    ],
  );
}
