import 'package:flutter/material.dart';

void main() {
  runApp(const FinSecureDashboardApp());
}

class FinSecureDashboardApp extends StatelessWidget {
  const FinSecureDashboardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'FinSecure Dashboard',
      theme: ThemeData(
        primarySwatch: Colors.indigo,
        scaffoldBackgroundColor: Colors.grey[100],
      ),
      home: const DashboardScreen(),
    );
  }
}

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(
        title: const Text('FinSecure - Dashboard', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.indigo[900],
        foregroundColor: Colors.white,
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: BoxDecoration(color: Colors.indigo[900]),
              child: const Text(
                'Menu FinSecure',
                style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.dashboard),
              title: const Text('Dashboard Principal'),
              onTap: () {
              },
            ),
            ListTile(
              leading: const Icon(Icons.settings),
              title: const Text('Configurações'),
              onTap: () {},
            ),
          ],
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: _buildResponsiveLayout(width),
      ),
    );
  }

  Widget _buildResponsiveLayout(double width) {
    final List<Widget> cards = [
      const DashboardCard(title: 'Receita Mensal', value: 'R\$ 125.430', icon: Icons.attach_money, color: Colors.green),
      const DashboardCard(title: 'Despesas', value: 'R\$ 32.100', icon: Icons.money_off, color: Colors.redAccent),
      const DashboardCard(title: 'Contas Ativas', value: '1.234', icon: Icons.account_balance_wallet, color: Colors.indigo),
      const DashboardCard(title: 'Rendimento', value: '15.3%', icon: Icons.trending_up, color: Colors.orange),
    ];

    if (width < 600) {
      return ListView(
        children: cards.map((c) => Padding(padding: const EdgeInsets.only(bottom: 16.0), child: c)).toList(),
      );
    } else if (width <= 900) {
      double cardWidth = (width - 32 - 16) / 2; 
      
      return Wrap(
        spacing: 16.0,
        runSpacing: 16.0,
        children: cards.map((c) => SizedBox(width: cardWidth, child: c)).toList(),
      );
    } else {
      return Row(
        children: [
          Expanded(child: cards[0]),
          const SizedBox(width: 16.0),
          Expanded(child: cards[1]),
          const SizedBox(width: 16.0),
          Expanded(child: cards[2]),
          const SizedBox(width: 16.0),
          Expanded(child: cards[3]),
        ],
      );
    }
  }
}

class DashboardCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color color;

  const DashboardCard({
    super.key,
    required this.title,
    required this.value,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 140,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(15.0),
        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 8, offset: Offset(0, 4)),
        ],
      ),
      child: Stack(
        children: [
          Positioned(
            right: -20,
            bottom: -20,
            child: Icon(
              icon,
              size: 110,
              color: Colors.white.withValues(alpha: 0.2),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Row(
                  children: [
                    Icon(icon, color: Colors.white, size: 24),
                    const SizedBox(width: 8.0),
                    Flexible(
                      child: Text(
                        title,
                        style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w500),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
                const Spacer(),
                Text(
                  value,
                  style: const TextStyle(color: Colors.white, fontSize: 26, fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}