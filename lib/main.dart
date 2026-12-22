
import 'package:flutter/material.dart';
import 'package:sing_box/sing_box.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  try {
    await SingBox.instance.initialize(
      const SingBoxOptions(
        android: SingBoxAndroidOptions(
          notificationTitle: 'SNAPCHAT VPN',
          stopActionTitle: 'Disconnect',
        ),
      ),
    );

    runApp(const SnapchatVPNApp());
  } catch (e) {
    runApp(InitializationErrorApp(error: e.toString()));
  }
}

class SnapchatVPNApp extends StatelessWidget {
  const SnapchatVPNApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'SNAPCHAT VPN',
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

class InitializationErrorApp extends StatelessWidget {
  final String error;

  const InitializationErrorApp({super.key, required this.error});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        backgroundColor: const Color(0xFF101827),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Text(
              'تعذر تشغيل محرك VPN:\n$error',
              textAlign: TextAlign.center,
            ),
          ),
        ),
      ),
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

  final protocols = ['VLESS', 'VMess', 'Trojan'];

  final countries = [
    '🇩🇪 ألمانيا',
    '🇫🇷 فرنسا',
    '🇳🇱 هولندا',
    '🇺🇸 أمريكا',
    '🇨🇦 كندا',
    '🇸🇪 السويد',
    '🇫🇮 فنلندا',
    '🇮🇹 إيطاليا',
    '🇯🇵 اليابان',
    '🇰🇷 كوريا',
    '🇦🇪 الإمارات',
    '🇸🇦 السعودية',
  ];

  Future<void> connectVPN() async {
    final config = configController.text.trim();

    if (config.isEmpty) {
      message('أدخل رابط خادم مصرح باستخدامه أولاً');
      return;
    }

    final validProtocol =
        (protocol == 'VLESS' && config.startsWith('vless://')) ||
        (protocol == 'VMess' && config.startsWith('vmess://')) ||
        (protocol == 'Trojan' && config.startsWith('trojan://'));

    if (!validProtocol) {
      message('الرابط لا يطابق البروتوكول المحدد');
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

      message('تم تشغيل الاتصال');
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
    setState(() {
      busy = true;
      status = 'جارٍ الفصل...';
    });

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

  Widget buildCard(String title, Widget child) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: const Color(0xFF202D40),
        borderRadius: BorderRadius.circular(16),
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
            'SNAPCHAT VPN',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          centerTitle: true,
        ),
        body: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const SizedBox(height: 15),
            const Icon(
              Icons.shield_rounded,
              size: 85,
              color: Colors.tealAccent,
            ),
            const SizedBox(height: 12),
            const Center(
              child: Text(
                'SNAPCHAT VPN',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 8),
            const Center(
              child: Text(
                'اتصال آمن بخادم VPN',
                style: TextStyle(color: Colors.white60),
              ),
            ),
            const SizedBox(height: 25),
            Center(
              child: Text(
                status,
                style: TextStyle(
                  fontSize: 23,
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
              'رابط الخادم',
              TextField(
                controller: configController,
                maxLines: 4,
                enabled: !busy && !connected,
                decoration: const InputDecoration(
                  hintText: 'الصق رابط VLESS أو VMess أو Trojan',
                  border: OutlineInputBorder(),
                ),
              ),
            ),
            const SizedBox(height: 25),
            SizedBox(
              height: 56,
              child: ElevatedButton.icon(
                onPressed: busy
                    ? null
                    : connected
                        ? disconnectVPN
                        : connectVPN,
                icon: Icon(
                  connected
                      ? Icons.power_settings_new
                      : Icons.vpn_lock,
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
            const SizedBox(height: 25),
            Center(
              child: TextButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.telegram),
                label: const Text('Join Us - قناة Telegram'),
              ),
            ),
            const Center(
              child: Text(
                'SNAPCHAT VPN',
                style: TextStyle(color: Colors.white38),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
