import 'package:flutter/material.dart';

void main() {
  runApp(const BasraApp());
}

class BasraApp extends StatelessWidget {
  const BasraApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'بصره',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF0F766E)),
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int index = 0;

  final List<String> chats = [
    'أحمد البصري — شلونك؟',
    'نور — دزيتلك الصور',
    'عائلة — العشاء الساعة 8',
  ];

  final List<String> stories = [
    'كورنيش البصرة — اليوم',
    'سوق العشار — الآن',
    'شناشيل — ذكرى',
  ];

  final List<String> channels = [
    'أخبار البصرة الرسمية',
    'عروض وتخفيضات الجنوب',
    'مجتمع المطورين',
  ];

  @override
  Widget build(BuildContext context) {
    final pages = [
      ListView.separated(
        itemCount: chats.length,
        separatorBuilder: (_, __) => const Divider(height: 1),
        itemBuilder: (_, i) => ListTile(
          leading: const CircleAvatar(child: Icon(Icons.person)),
          title: Text(chats[i]),
          subtitle: const Text('رسالة جديدة'),
        ),
      ),
      ListView.builder(
        itemCount: stories.length,
        itemBuilder: (_, i) => Card(
          margin: const EdgeInsets.all(12),
          child: ListTile(
            leading: const CircleAvatar(child: Icon(Icons.auto_stories)),
            title: Text(stories[i]),
            subtitle: const Text('ستوري متاح لـ 24 ساعة'),
          ),
        ),
      ),
      ListView.builder(
        itemCount: channels.length,
        itemBuilder: (_, i) => ListTile(
          leading: const CircleAvatar(child: Icon(Icons.campaign)),
          title: Text(channels[i]),
          subtitle: const Text('قناة عامة'),
        ),
      ),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('بصره')),
      body: pages[index],
      bottomNavigationBar: NavigationBar(
        selectedIndex: index,
        onDestinationSelected: (i) => setState(() => index = i),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.chat), label: 'الدردشات'),
          NavigationDestination(icon: Icon(Icons.circle), label: 'الستوريات'),
          NavigationDestination(icon: Icon(Icons.campaign), label: 'القنوات'),
        ],
      ),
    );
  }
}
