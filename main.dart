import 'package:flutter/material.dart';

void main() => runApp(const ServerVpnApp());

class ServerVpnApp extends StatelessWidget {
  const ServerVpnApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    title: 'SERVER VPN',
    theme: ThemeData.dark(useMaterial3: true).copyWith(
      scaffoldBackgroundColor: const Color(0xFF09090D),
      colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFFE52D68), brightness: Brightness.dark),
    ),
    home: const HomePage(),
  );
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int tab = 0;
  String service = 'YouTube';
  bool connected = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('SERVER VPN', style: TextStyle(fontWeight: FontWeight.w900, letterSpacing: 1.4)),
        centerTitle: true,
        backgroundColor: Colors.transparent,
      ),
      body: SafeArea(child: IndexedStack(index: tab, children: [
        _home(),
        _simple('السرعة', Icons.speed),
        _simple('السجلات', Icons.history),
        _simple('الإعدادات', Icons.settings),
      ])),
      bottomNavigationBar: NavigationBar(
        selectedIndex: tab,
        onDestinationSelected: (v) => setState(() => tab = v),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), label: 'الرئيسية'),
          NavigationDestination(icon: Icon(Icons.speed), label: 'السرعة'),
          NavigationDestination(icon: Icon(Icons.history), label: 'السجلات'),
          NavigationDestination(icon: Icon(Icons.settings), label: 'الإعدادات'),
        ],
      ),
    );
  }

  Widget _home() => ListView(
    padding: const EdgeInsets.all(20),
    children: [
      const Text('اتصال آمن وسهل', textAlign: TextAlign.center, style: TextStyle(fontSize: 18, color: Colors.white70)),
      const SizedBox(height: 24),
      Center(child: InkWell(
        borderRadius: BorderRadius.circular(100),
        onTap: () => setState(() => connected = !connected),
        child: Container(
          width: 190, height: 190,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: const LinearGradient(colors: [Color(0xFFE52D68), Color(0xFF742A9B)]),
            boxShadow: [BoxShadow(color: const Color(0xFFE52D68).withOpacity(.35), blurRadius: 35, spreadRadius: 4)],
          ),
          child: Icon(connected ? Icons.power_settings_new : Icons.power_settings_new, size: 82, color: Colors.white),
        ),
      )),
      const SizedBox(height: 14),
      Text(connected ? 'تشغيل تجريبي' : 'غير متصل', textAlign: TextAlign.center, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
      const SizedBox(height: 28),
      const Text('اختر الخدمة', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
      const SizedBox(height: 12),
      Wrap(spacing: 10, runSpacing: 10, children: ['YouTube', 'Snapchat', 'أخرى'].map((s) =>
        ChoiceChip(label: Text(s), selected: service == s, onSelected: (_) => setState(() => service = s))
      ).toList()),
      const SizedBox(height: 24),
      const Text('نوع السيرفر', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
      const SizedBox(height: 12),
      for (final p in ['VLESS', 'VMess', 'Trojan'])
        Card(color: const Color(0xFF191922), child: ListTile(
          leading: const Icon(Icons.dns, color: Color(0xFFE52D68)),
          title: Text(p),
          subtitle: const Text('أضف إعدادات سيرفر مصرحاً بها'),
          trailing: const Icon(Icons.chevron_right),
        )),
      const SizedBox(height: 12),
      const Text('ملاحظة: زر الاتصال في هذه النسخة تجريبي، ولا ينشئ اتصال VPN حقيقياً.', style: TextStyle(color: Colors.white54)),
    ],
  );

  Widget _simple(String title, IconData icon) => Center(child: Column(
    mainAxisSize: MainAxisSize.min,
    children: [Icon(icon, size: 54, color: const Color(0xFFE52D68)), const SizedBox(height: 12), Text(title, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)), const Text('ستتوفر التفاصيل عند ربط محرك VPN الحقيقي.', style: TextStyle(color: Colors.white54))],
  ));
}
