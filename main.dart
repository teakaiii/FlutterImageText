import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'My Profile App',
      theme: ThemeData(
        primarySwatch: Colors.blueGrey,
      ),
      home: ProfilePage(),
    );
  }
}

class ProfilePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('My Profile'),
        centerTitle: true,
        backgroundColor: Colors.grey,
        elevation: 0,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 180,
              height: 180,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  width: 5,
                  color: Colors.blueGrey,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.blue,
                    blurRadius: 100,
                    offset: Offset(0, 5),
                  ),
                ],
              ),
              child: ClipOval(
                child: Image.network(
                  'https://lh3.googleusercontent.com/a/ACg8ocJqa4MWdLD9dyWpb0BHYwVI4KJb1iHuHEc_khbZ-SwH4YtXgvQI=s288-c-no',
                  width: 180, // Adjusted size
                  height: 180, // Adjusted size
                  fit: BoxFit.cover,
                ),
              ),
            ),
            SizedBox(height: 20), // Reduced spacing
            Text(
              'Jenny Rose O. Padillo',
              style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.bold,
                color: Colors.blueGrey,
              ),
            ),
            SizedBox(height: 15), // Adjusted spacing
            Text(
              'Bachelor of Science in Information Technology',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.blueGrey[500],
              ),
            ),
            SizedBox(height: 20), // Adjusted spacing
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 30.0), // Added padding for text
              child: Text(
                'I enjoy challenging myself every day, whether it is difficult or simple, and I feel fulfilled whenever I do a task well. I am passionate about doing a lot of things that I don’t know how to do or have no idea how to do.',
                style: TextStyle(
                  fontSize: 18, // Adjusted font size
                  fontWeight: FontWeight.w300, // Corrected weight
                  color: Colors.grey[600], // Adjusted color
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
