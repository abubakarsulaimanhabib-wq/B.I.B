import 'package:flutter/material.dart';

void main() => runApp(const BIBApp());

class BIBApp extends StatelessWidget {
  const BIBApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'B.I.B',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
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
  int index = 0;

  final pages = const [
    DashboardPage(),
    WalletPage(),
    HistoryPage(),
    SupportPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[index],
      bottomNavigationBar: NavigationBar(
        selectedIndex: index,
        onDestinationSelected: (i) => setState(() => index = i),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'Home'),
          NavigationDestination(icon: Icon(Icons.account_balance_wallet_outlined), selectedIcon: Icon(Icons.account_balance_wallet), label: 'Wallet'),
          NavigationDestination(icon: Icon(Icons.receipt_long_outlined), selectedIcon: Icon(Icons.receipt_long), label: 'History'),
          NavigationDestination(icon: Icon(Icons.support_agent_outlined), selectedIcon: Icon(Icons.support_agent), label: 'Support'),
        ],
      ),
    );
  }
}

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text('B.I.B', style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold)),
          const SizedBox(height: 6),
          const Text('Buy Data • Airtime • Wallet', style: TextStyle(fontSize: 16)),
          const SizedBox(height: 24),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: const [
                Text('Wallet Balance', style: TextStyle(fontSize: 15)),
                SizedBox(height: 8),
                Text('₦0.00', style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold)),
              ]),
            ),
          ),
          const SizedBox(height: 20),
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            children: const [
              ServiceCard(icon: Icons.wifi, title: 'Buy Data'),
              ServiceCard(icon: Icons.phone_android, title: 'Buy Airtime'),
              ServiceCard(icon: Icons.people_alt_outlined, title: 'Referral Bonus'),
              ServiceCard(icon: Icons.support_agent, title: 'Customer Support'),
            ],
          ),
        ],
      ),
    );
  }
}

class ServiceCard extends StatelessWidget {
  final IconData icon;
  final String title;
  const ServiceCard({super.key, required this.icon, required this.title});
  @override
  Widget build(BuildContext context) => Card(
    child: InkWell(
      onTap: () => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('$title - coming soon'))),
      borderRadius: BorderRadius.circular(12),
      child: Center(child: Column(mainAxisSize: MainAxisSize.min, children: [
        Icon(icon, size: 38),
        const SizedBox(height: 10),
        Text(title, textAlign: TextAlign.center, style: const TextStyle(fontWeight: FontWeight.w600)),
      ])),
    ),
  );
}

class WalletPage extends StatelessWidget {
  const WalletPage({super.key});
  @override
  Widget build(BuildContext context) => const Center(child: Text('Wallet\n\nBalance: ₦0.00', textAlign: TextAlign.center, style: TextStyle(fontSize: 22)));
}

class HistoryPage extends StatelessWidget {
  const HistoryPage({super.key});
  @override
  Widget build(BuildContext context) => const Center(child: Text('Transaction History\n\nNo transactions yet', textAlign: TextAlign.center, style: TextStyle(fontSize: 20)));
}

class SupportPage extends StatelessWidget {
  const SupportPage({super.key});
  @override
  Widget build(BuildContext context) => const Center(child: Text('Customer Support\n\nB.I.B Support', textAlign: TextAlign.center, style: TextStyle(fontSize: 22)));
}
