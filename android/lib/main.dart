import 'package:flutter/material.dart';

void main() => runApp(const OpsPulseApp());

const lime = Color(0xFF9BEF59);
const ink = Color(0xFF0B0F0D);
const panel = Color(0xFF141A17);

class OpsPulseApp extends StatelessWidget {
  const OpsPulseApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'OpsPulse',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: ink,
        colorScheme: const ColorScheme.dark(primary: lime, surface: panel),
        appBarTheme: const AppBarTheme(backgroundColor: ink, elevation: 0),
        useMaterial3: true,
      ),
      home: const OwnerHomePage(),
    );
  }
}

class OwnerHomePage extends StatelessWidget {
  const OwnerHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        titleSpacing: 18,
        title: Row(children: [
          const Icon(Icons.pulse, color: lime, size: 27),
          const SizedBox(width: 8),
          const Text('OpsPulse', style: TextStyle(fontWeight: FontWeight.w800)),
        ]),
        actions: [
          IconButton(onPressed: () {}, icon: const Icon(Icons.notifications_none)),
          const Padding(
            padding: EdgeInsets.only(right: 16),
            child: CircleAvatar(radius: 16, backgroundColor: Color(0xFF35443A), child: Text('RR', style: TextStyle(color: lime, fontSize: 11))),
          ),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 28),
          children: [
            const Text('Good morning, Rohit 👋', style: TextStyle(color: Colors.white70, fontSize: 13)),
            const SizedBox(height: 5),
            const Text('Your Operations at a Glance', style: TextStyle(fontSize: 21, fontWeight: FontWeight.w800)),
            const SizedBox(height: 5),
            const Text('Real-time fleet, deliveries, finance and business performance', style: TextStyle(color: Colors.white60, fontSize: 11)),
            const SizedBox(height: 18),
            const Wrap(spacing: 10, runSpacing: 10, children: [
              MetricCard(icon: Icons.local_shipping_outlined, label: 'Total Vehicles', value: '142', change: '+6.8%'),
              MetricCard(icon: Icons.route_outlined, label: 'Active Trips', value: '58', change: '+12.1%'),
              MetricCard(icon: Icons.inventory_2_outlined, label: 'Deliveries', value: '1,284', change: '+9.3%'),
              MetricCard(icon: Icons.account_balance_wallet_outlined, label: 'Total Expenses', value: '₹12.46L', change: '-4.2%'),
            ]),
            const SizedBox(height: 18),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(color: panel, border: Border.all(color: const Color(0xFF2D3730)), borderRadius: BorderRadius.circular(13)),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                const Text('Live Fleet Tracking', style: TextStyle(fontWeight: FontWeight.w700)),
                const SizedBox(height: 12),
                Container(
                  height: 165,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(9),
                    color: const Color(0xFF19231D),
                    image: const DecorationImage(image: AssetImage(''), fit: BoxFit.cover, onError: _ignoreImageError),
                  ),
                  child: const Center(child: Column(mainAxisSize: MainAxisSize.min, children: [
                    Icon(Icons.map_outlined, color: lime, size: 34),
                    SizedBox(height: 8),
                    Text('Connect a GPS provider to view live vehicles', style: TextStyle(color: Colors.white70, fontSize: 11)),
                    SizedBox(height: 4),
                    Text('Map preview · GPS integration pending', style: TextStyle(color: Colors.white38, fontSize: 9)),
                  ])),
                ),
              ]),
            ),
            const SizedBox(height: 14),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(color: panel, border: Border.all(color: const Color(0xFF2D3730)), borderRadius: BorderRadius.circular(13)),
              child: const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('Recent Operations', style: TextStyle(fontWeight: FontWeight.w700)),
                SizedBox(height: 14),
                OperationRow(icon: Icons.check_circle_outline, title: 'Delivery DEL-7842 completed', subtitle: 'Patna Warehouse · 18 min ago'),
                Divider(color: Color(0xFF2D3730), height: 22),
                OperationRow(icon: Icons.build_outlined, title: 'Vehicle maintenance due', subtitle: 'JH10CD5678 · 5 min ago'),
                Divider(color: Color(0xFF2D3730), height: 22),
                OperationRow(icon: Icons.local_gas_station_outlined, title: 'Low fuel alert', subtitle: 'BR01AB1234 · 12 min ago'),
              ]),
            ),
          ],
        ),
      ),
      bottomNavigationBar: NavigationBar(
        backgroundColor: panel,
        indicatorColor: const Color(0xFF31452E),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), label: 'Home'),
          NavigationDestination(icon: Icon(Icons.task_alt), label: 'Tasks'),
          NavigationDestination(icon: Icon(Icons.add_circle_outline), label: 'Create'),
          NavigationDestination(icon: Icon(Icons.folder_outlined), label: 'Records'),
          NavigationDestination(icon: Icon(Icons.more_horiz), label: 'More'),
        ],
      ),
    );
  }
}

void _ignoreImageError(Object error, StackTrace? stackTrace) {}

class MetricCard extends StatelessWidget {
  const MetricCard({super.key, required this.icon, required this.label, required this.value, required this.change});
  final IconData icon;
  final String label, value, change;

  @override
  Widget build(BuildContext context) => SizedBox(
    width: (MediaQuery.sizeOf(context).width - 42) / 2,
    child: Container(
      padding: const EdgeInsets.all(13),
      decoration: BoxDecoration(color: panel, border: Border.all(color: const Color(0xFF2D3730)), borderRadius: BorderRadius.circular(11)),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Icon(icon, color: lime, size: 19),
        const SizedBox(height: 12),
        Text(value, style: const TextStyle(fontSize: 21, fontWeight: FontWeight.w800)),
        const SizedBox(height: 3),
        Text(label, style: const TextStyle(color: Colors.white70, fontSize: 10)),
        const SizedBox(height: 5),
        Text(change, style: const TextStyle(color: lime, fontSize: 10)),
      ]),
    ),
  );
}

class OperationRow extends StatelessWidget {
  const OperationRow({super.key, required this.icon, required this.title, required this.subtitle});
  final IconData icon;
  final String title, subtitle;
  @override
  Widget build(BuildContext context) => Row(children: [
    Icon(icon, color: lime, size: 19),
    const SizedBox(width: 11),
    Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(title, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600)),
      const SizedBox(height: 4),
      Text(subtitle, style: const TextStyle(color: Colors.white54, fontSize: 9)),
    ])),
  ]);
}