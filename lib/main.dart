
import 'package:flutter/material.dart';
import 'package:sing_box/sing_box.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await SingBox.instance.initialize(
    const SingBoxOptions(
      android: SingBoxAndroidOptions(
        notificationTitle: 'SERVER VPN',
      ),
    ),
  );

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
  final configController = TextEditingController();

  bool connected = false;
  bool busy = false;

  String protocol = 'VLESS';
  String country = '🇩🇪 ألمانيا';
  String status = 'غير متصل';

  final protocols = [
    'VLESS',
    'VMess',
    'SSH',
    'Hysteria UDP',
    'DNSTT',
    'OpenVPN 3',
  ];

  final countries = [
    '🇩🇪 ألمانيا',
    '🇫🇷 فرنسا',
    '🇳🇱 هولندا',
    '🇺🇸 أمريكا',
    '🇨🇦 كندا',
    '🇬🇧 بريطانيا',
    '🇮🇹 إيطاليا',
  ];

  Future<void> connectVPN() async {
    final config = configController.text.trim();

    if (config.isEmpty) {
      message('أدخل إعدادات خادم مصرح باستخدامه أولاً');
      return;
    }

    setState(() {
      busy = true;
      status = 'جارٍ الاتصال...';
    });

    try {
      await SingBox.instance.connect(config);

      if (!mounted) return;

      setState(() {
        connected = true;
        status = 'متصل';
      });

      message('تم الاتصال بنجاح');
    } catch (e) {
      if (!mounted) return;

      setState(() {
        connected = false;
        status = 'فشل الاتصال';
      });

      message('تعذر الاتصال: $e');
    } finally {
      if (mounted) {
        setState(() => busy = false);
      }
    }
  }

  Future<void> disconnectVPN() async {
    setState(() => busy = true);

    try {
      await SingBox.instance.disconnect();

      if (!mounted) return;

      setState(() {
        connected = false;
        status = 'غير متصل';
      });

      message('تم فصل الاتصال');
    } catch (e) {
      message('تعذر فصل الاتصال: $e');
    } finally {
      if (mounted) {
        setState(() => busy = false);
      }
    }
  }

  void message(String value) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(value)),
    );
  }

  @override
  void dispose() {
    configController.dispose();
    super.dispose();
  }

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
        ),
        body: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const SizedBox(height: 20),

            const Icon(
              Icons.shield,
              size: 75,
              color: Colors.tealAccent,
            ),

            const SizedBox(height: 15),

            const Center(
              child: Text(
                'اتصال آمن بالإنترنت',
                style: TextStyle(fontSize: 19),
              ),
            ),

            const SizedBox(height: 20),

            Center(
              child: Text(
                status,
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: connected
                      ? Colors.greenAccent
                      : Colors.white70,
                ),
              ),
            ),

            const SizedBox(height: 25),

            buildCard(
              'اختيار الدولة',
              DropdownButton<String>(
                value: country,
                isExpanded: true,
                underline: const SizedBox(),
                items: countries.map((item) {
                  return DropdownMenuItem(
                    value: item,
                    child: Text(item),
                  );
                }).toList(),
                onChanged: busy || connected
                    ? null
                    : (value) {
                        if (value != null) {
                          setState(() => country = value);
                        }
                      },
              ),
            ),

            const SizedBox(height: 15),

            buildCard(
              'نوع البروتوكول',
              DropdownButton<String>(
                value: protocol,
                isExpanded: true,
                underline: const SizedBox(),
                items: protocols.map((item) {
                  return DropdownMenuItem(
                    value: item,
                    child: Text(item),
                  );
                }).toList(),
                onChanged: busy || connected
                    ? null
                    : (value) {
                        if (value != null) {
                          setState(() => protocol = value);
                        }
                      },
              ),
            ),

            const SizedBox(height: 15),

            buildCard(
              'إعدادات الخادم',
              TextField(
                controller: configController,
                maxLines: 5,
                enabled: !busy && !connected,
                decoration: const InputDecoration(
                  hintText:
                      'الصق رابط الاتصال أو إعدادات الخادم هنا',
                  border: OutlineInputBorder(),
                ),
              ),
            ),

            const SizedBox(height: 25),

            SizedBox(
              height: 55,
              child: ElevatedButton.icon(
                onPressed: busy
                    ? null
                    : connected
                        ? disconnectVPN
                        : connectVPN,
                icon: Icon(
                  connected
                      ? Icons.power_off
                      : Icons.power_settings_new,
                ),
                label: Text(
                  busy
                      ? 'يرجى الانتظار...'
                      : connected
                          ? 'فصل الاتصال'
                          : 'اتصال',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor:
                      connected ? Colors.red : Colors.teal,
                  foregroundColor: Colors.white,
                ),
              ),
            ),

            const SizedBox(height: 20),

            const Center(
              child: Text(
                'SERVER VPN',
                style: TextStyle(color: Colors.white54),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildCard(String title, Widget child) {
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
          const SizedBox(height: 12),
          child,
        ],
      ),
    );
  }
}
