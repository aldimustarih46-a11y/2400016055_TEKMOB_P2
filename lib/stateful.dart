import 'package:flutter/material.dart';

class StatefulPraktikum extends StatefulWidget {
  const StatefulPraktikum({super.key});

  @override
  State<StatefulPraktikum> createState() => _StatefulPraktikumState();
}

class _StatefulPraktikumState extends State<StatefulPraktikum> {
  int counter = 0;
  bool isDark = false;

  void tambah() {
    setState(() {
      counter++;
    });
  }

  void kurang() {
    setState(() {
      counter--;
    });
  }

  void toggleTheme() {
    setState(() {
      isDark = !isDark;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Stateful Page"),
        centerTitle: true,
      ),
      body: AnimatedContainer(
        duration: const Duration(milliseconds: 500),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: isDark
                ? [Colors.black, Colors.grey]
                : [Color(0xFF43e97b), Color(0xFF38f9d7)],
          ),
        ),
        child: Center(
          child: Card(
            elevation: 12,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(25),
            ),
            child: Padding(
              padding: const EdgeInsets.all(25),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.touch_app, size: 60, color: Colors.blue),

                  const SizedBox(height: 10),

                  Text(
                    "Counter: $counter",
                    style: const TextStyle(
                        fontSize: 22, fontWeight: FontWeight.bold),
                  ),

                  const SizedBox(height: 15),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      ElevatedButton(
                        onPressed: kurang,
                        child: const Text("-"),
                      ),
                      const SizedBox(width: 10),
                      ElevatedButton(
                        onPressed: tambah,
                        child: const Text("+"),
                      ),
                    ],
                  ),

                  const SizedBox(height: 15),

                  ElevatedButton.icon(
                    onPressed: toggleTheme,
                    icon: const Icon(Icons.color_lens),
                    label: const Text("Ganti Tema"),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}