
import 'package:flutter/material.dart';

void main() {
  runApp(const ServerVPNApp());
}

class ServerVPNApp extends StatelessWidget {
  const ServerVPNApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'SERVER VPN',
      theme: ThemeData.dark(),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF101018),
      appBar: AppBar(
        title: const Text('SERVER VPN'),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.shield,
              size: 90,
              color: Colors.pinkAccent,
            ),
            const SizedBox(height: 20),
            const Text(
              'SERVER VPN',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: () {},
              child: const Text('اتصال'),
            ),
            const SizedBox(height: 15),
            const Text('YouTube  •  Snapchat  •  Other'),
          ],
        ),
      ),
    );
  }
}
