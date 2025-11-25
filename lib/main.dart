import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(home: OPMApp()));
}

class OPMApp extends StatefulWidget {
  const OPMApp({super.key});

  @override
  State<OPMApp> createState() => _OPMAppState();
}

class _OPMAppState extends State<OPMApp> {
  final List<String> _avatars = [
    'assets/OPM-IMG1.jpg',
    'assets/OPM-IMG2.jpg',
    'assets/OPM-IMG3.jpg',
    'assets/OPM-PUNCH.jpg',
    'assets/icon.png',
    'assets/icon1.jpg',
    'assets/img.png',
  ];
  int _currentAvatarIndex = 0;
  int _noOfPunches = 0;

  void _changeAvatar() {
    setState(() {
      _currentAvatarIndex = (_currentAvatarIndex + 1) % _avatars.length;
    });
  }

  void _punch() {
    setState(() {
      _noOfPunches++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[900],
      appBar: AppBar(
        title: Text("SAITAMA"),
        centerTitle: true,
        backgroundColor: Colors.grey[800],
        elevation: 0.0,
      ),

      body: Padding(
        padding: EdgeInsets.fromLTRB(30.0, 40.0, 30.0, 0.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // AVATAR
            Center(
              child: GestureDetector(
                onTap: _changeAvatar,
                child: CircleAvatar(
                  backgroundImage: AssetImage(_avatars[_currentAvatarIndex]),
                  radius: 50.0,
                ),
              ),
            ),

            // divider
            Divider(height: 60.0, color: Colors.grey[800]),

            // Name
            Text(
              "NAME:",
              style: TextStyle(color: Colors.grey, letterSpacing: 3.0),
            ),
            // Space between the text
            SizedBox(height: 10.0),
            // name
            Text(
              "Saitama",
              style: TextStyle(
                color: Colors.orangeAccent,
                letterSpacing: 3.0,
                fontSize: 30,
                fontWeight: FontWeight.bold,
              ),
            ),
            // Space between the text
            SizedBox(height: 25.0),

            // DETAILS
            Text(
              "POWER:",
              style: TextStyle(color: Colors.grey, letterSpacing: 3.0),
            ),
            // Space between the text
            SizedBox(height: 10.0),
            // detail
            Text(
              "ONE PUNCH",
              style: TextStyle(
                color: Colors.orangeAccent,
                letterSpacing: 3.0,
                fontSize: 30,
                fontWeight: FontWeight.bold,
              ),
            ),
            // Space between the text
            SizedBox(height: 25.0),

            // row for 2 things - icon, email
            Row(
              children: [
                //Icon
                Icon(Icons.email, color: Colors.grey[400]),
                // Space between the text
                SizedBox(width: 10.0),
                // email
                Text(
                  "saitaman@opm.com",
                  style: TextStyle(
                    color: Colors.grey[400],
                    fontSize: 18.0,
                    letterSpacing: 1.0,
                  ),
                ),
              ],
            ),

            // Space between the text
            SizedBox(height: 25.0),

            // Punches
            Text(
              "No. of Monsters Killed using 1 PUNCH:",
              style: TextStyle(color: Colors.grey, letterSpacing: 3.0),
            ),
            // Space between the text
            SizedBox(height: 10.0),
            // detail
            Text(
              '$_noOfPunches',
              style: TextStyle(
                color: Colors.orangeAccent,
                letterSpacing: 3.0,
                fontSize: 30,
                fontWeight: FontWeight.bold,
              ),
            ),
            // Space between the text
            SizedBox(height: 25.0),

            Spacer(),
            // Punch Button
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                GestureDetector(
                  onTap: _punch,
                  child: CircleAvatar(
                    backgroundImage: AssetImage('assets/OPM-P.jpg'),
                    radius: 25.0,
                  ),
                ),
              ],
            ),
            SizedBox(height: 20.0),
          ],
        ),
      ),
    );
  }
}
