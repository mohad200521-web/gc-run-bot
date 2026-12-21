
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
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF101827),
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.teal,
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  bool connected = false;
  String protocol = 'VLESS';
  String country = '🇩🇪 ألمانيا';

  final countries = [
    '🇩🇪 ألمانيا',
    '🇫🇷 فرنسا',
    '🇳🇱 هولندا',
    '🇺🇸 أمريكا',
    '🇨🇦 كندا',
    '🇬🇧 بريطانيا',
    '🇮🇹 إيطاليا',
  ];

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: const Text(
            'SERVER VPN',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          centerTitle: true,
          backgroundColor: const Color(0xFF101827),
          actions: [
            IconButton(
              icon: const Icon(Icons.settings),
              onPressed: () {
                showMessage('الإعدادات قيد التطوير');
              },
            ),
          ],
        ),
        body: SafeArea(
          child: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              const SizedBox(height: 20),

              const Center(
                child: Text(
                  'اتصال آمن بالإنترنت',
                  style: TextStyle(
                    fontSize: 17,
                    color: Colors.white70,
                  ),
                ),
              ),

              const SizedBox(height: 35),

              Center(
                child: GestureDetector(
                  onTap: () {
                    showMessage(
                      'يلزم إعداد محرك VPN وخادم حقيقي لتفعيل الاتصال',
                    );
                  },
                  child: Container(
                    width: 155,
                    height: 155,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: const Color(0xFF193B3A),
                      border: Border.all(
                        color: Colors.tealAccent,
                        width: 3,
                      ),
                    ),
                    child: Icon(
                      Icons.power_settings_new,
                      size: 75,
                      color: Colors.tealAccent,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              Center(
                child: Text(
                  connected ? 'متصل' : 'غير متصل',
                  style: const TextStyle(
                    fontSize: 25,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              const SizedBox(height: 8),

              const Center(
                child: Text(
                  'SERVER VPN',
                  style: TextStyle(color: Colors.white54),
                ),
              ),

              const SizedBox(height: 35),

              buildCard(
                title: 'اختيار الدولة',
                child: DropdownButton<String>(
                  value: country,
                  isExpanded: true,
                  underline: const SizedBox(),
                  items: countries.map((item) {
                    return DropdownMenuItem(
                      value: item,
                      child: Text(item),
                    );
                  }).toList(),
                  onChanged: (value) {
                    if (value != null) {
                      setState(() => country = value);
                    }
                  },
                ),
              ),

              const SizedBox(height: 15),

              buildCard(
                title: 'نوع البروتوكول',
                child: DropdownButton<String>(
                  value: protocol,
                  isExpanded: true,
                  underline: const SizedBox(),
                  items: ['VLESS', 'VMess'].map((item) {
                    return DropdownMenuItem(
                      value: item,
                      child: Text(item),
                    );
                  }).toList(),
                  onChanged: (value) {
                    if (value != null) {
                      setState(() => protocol = value);
                    }
                  },
                ),
              ),

              const SizedBox(height: 25),

              SizedBox(
                height: 55,
                child: ElevatedButton.icon(
                  onPressed: () {
                    showMessage(
                      'الاتصال غير مفعل بعد. يلزم ربط محرك VPN بخادم حقيقي.',
                    );
                  },
                  icon: const Icon(Icons.power_settings_new),
                  label: const Text(
                    'اتصال',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.teal,
                    foregroundColor: Colors.white,
                  ),
                ),
              ),

              const SizedBox(height: 25),

              const Center(
                child: Text(
                  'VLESS  •  VMess',
                  style: TextStyle(
                    color: Colors.white54,
                    fontSize: 14,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildCard({
    required String title,
    required Widget child,
  }) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: const Color(0xFF202D40),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              color: Colors.tealAccent,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),
          child,
        ],
      ),
    );
  }

  void showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }
}
