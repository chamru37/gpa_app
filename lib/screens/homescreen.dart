import 'package:flutter/material.dart';
import 'package:project/screens/gpa_screen.dart';
import 'package:project/screens/routine_screen.dart';

class Homescreen extends StatelessWidget {
  const Homescreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("NEPAL GPA Calculator & Routine")),
      body: Stack(
        children: [
          /// Background Logo
          Center(
            child: Opacity(
              opacity: 0.08,

              child: Image.asset(
                "assets/images/logo.png",

                width: 400,
                height: 400,

                fit: BoxFit.contain,
              ),
            ),
          ),
          SizedBox(height: 20),

          /// Foreground Content
          Align(
            alignment: Alignment.bottomCenter,

            child: Padding(
              padding: EdgeInsets.only(bottom: 40, left: 20, right: 20),

              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,

                children: [
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.cyan,
                      padding: EdgeInsets.symmetric(
                        horizontal: 40,
                        vertical: 15,
                      ),
                    ),

                    child: Text(
                      "GPA Calculator",
                      style: TextStyle(color: Colors.white),
                    ),

                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => GPAScreen()),
                      );
                    },
                  ),

                  SizedBox(height: 20),

                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.cyan,
                      padding: EdgeInsets.symmetric(
                        horizontal: 40,
                        vertical: 15,
                      ),
                    ),

                    child: Text(
                      "Routine Planner",
                      style: TextStyle(color: Colors.white),
                    ),

                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => RoutineScreen()),
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
