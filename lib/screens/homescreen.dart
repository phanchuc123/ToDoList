import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Home Screen",
          style: TextStyle(color: Color.fromARGB(255, 148, 0, 0)),
        ),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              "Hello World",
              style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10), // tao khoang cach giua cac widget
            const Text(
              "Welcome to Flutter",
              style: TextStyle(fontSize: 30, fontWeight: FontWeight.w500),
            ),

            const SizedBox(height: 20),

            /// Row
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                Text("Flutter", style: TextStyle(fontSize: 20)),
                SizedBox(width: 10),
                Text("is awesome 🚀", style: TextStyle(fontSize: 20)),
              ],
            ),

            const SizedBox(height: 30),

            /// Stack
            SizedBox(
              height: 80,
              width: 200,
              child: Stack(
                children: const [
                  Positioned(
                    top: 0,
                    left: 0,
                    child: Text(
                      "Top Text",
                      style: TextStyle(
                        fontSize: 18,
                        backgroundColor: Colors.blue,
                      ),
                    ),
                  ),
                  Positioned(
                    top: 30,
                    left: 0,
                    child: Text(
                      "Bottom Text",
                      style: TextStyle(
                        fontSize: 18,
                        backgroundColor: Colors.red,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Container(
              alignment: Alignment.center,
              width: 200,
              height: 200,
              color: Colors.yellow,
              child: Text(
                "Container Text",
                style: TextStyle(fontSize: 18, color: Colors.black),
              ),
              // decoration: BoxDecoration(
              //   border: Border.all(width: 2, color: Colors.black),
              //   borderRadius: BorderRadius.circular(10),
              // ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Expanded(
                  flex: 1,
                  child: boxMethod(30, Colors.green, "Expanded 3"),
                ),
                Expanded(
                  flex: 1,
                  child: boxMethod(30, Colors.orange, "Expanded 2", true),
                ),
                Expanded(
                  flex: 1,
                  child: boxMethod(30, Colors.blue, "Expanded 1"),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Container boxMethod(
    int heightBox,
    Color color,
    String textBox, [
    bool boxRadius = false,
  ]) {
    return Container(
      height: heightBox.toDouble(),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(boxRadius ? 10 : 0),
      ),
      child: Center(child: Text(textBox)),
    );
  }
}
