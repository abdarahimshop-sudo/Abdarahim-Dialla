import 'package:flutter/material.dart';

import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';
import 'battery_calculator_screen.dart';
import 'brands_screen.dart';
import 'faults_screen.dart';
import 'favorites_screen.dart';
import 'obd_screen.dart';
import 'parts_screen.dart';
import 'tools_screen.dart';

class RootScreen extends StatefulWidget {
  const RootScreen({super.key});

  @override
  State<RootScreen> createState() => _RootScreenState();
}

class _RootScreenState extends State<RootScreen> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _index,
        children: const [
          HomeScreen(),
          PartsScreen(),
          FaultsScreen(),
          MoreScreen(),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (i) => setState(() => _index = i),
        destinations: const [
          NavigationDestination(
              icon: Icon(Icons.home_outlined),
              selectedIcon: Icon(Icons.home),
              label: 'الرئيسية'),
          NavigationDestination(
              icon: Icon(Icons.electrical_services_outlined),
              selectedIcon: Icon(Icons.electrical_services),
              label: 'القطع'),
          NavigationDestination(
              icon: Icon(Icons.report_problem_outlined),
              selectedIcon: Icon(Icons.report_problem),
              label: 'الأعطال'),
          NavigationDestination(
              icon: Icon(Icons.widgets_outlined),
              selectedIcon: Icon(Icons.widgets),
              label: 'المزيد'),
        ],
      ),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.bolt, color: AppTheme.orange),
            const SizedBox(width: 8),
            const Text('فني الكهرباء'),
          ],
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(12),
        children: const [
          _TipCard(),
          SizedBox(height: 8),
          _SectionGrid(),
        ],
      ),
    );
  }
}

class _TipCard extends StatelessWidget {
  const _TipCard();

  @override
  Widget build(BuildContext context) {
    final tip = context.watch<AppState>().tipOfTheDay;
    if (tip.title.isEmpty) return const SizedBox.shrink();
    return AppCard(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Row(
              children: [
                Icon(Icons.tips_and_updates, size: 18, color: AppTheme.orange),
                SizedBox(width: 8),
                Text('نصيحة اليوم',
                    style: TextStyle(
                        color: AppTheme.orange, fontWeight: FontWeight.bold)),
              ],
            ),
            const SizedBox(height: 10),
            Text(tip.title,
                style: const TextStyle(
                    fontWeight: FontWeight.bold, fontSize: 15)),
            const SizedBox(height: 6),
            Text(tip.body,
                style: const TextStyle(height: 1.5, color: Colors.white70)),
          ],
        ),
      ),
    );
  }
}

class _SectionGrid extends StatelessWidget {
  const _SectionGrid();

  void _push(BuildContext context, Widget screen) =>
      Navigator.of(context).push(
        MaterialPageRoute(builder: (_) => screen),
      );

  @override
  Widget build(BuildContext context) {
    final tiles = <Widget>[
      _SectionTile(
        label: 'سيارات قديمة',
        icon: Icons.history_edu,
        color: const Color(0xFFFF9F1C),
        onTap: () => _push(
            context, const PartsScreen(initialEra: 'classic', titled: true)),
      ),
      _SectionTile(
        label: 'سيارات حديثة',
        icon: Icons.directions_car,
        color: const Color(0xFF4CC9F0),
        onTap: () => _push(
            context, const PartsScreen(initialEra: 'modern', titled: true)),
      ),
      _SectionTile(
        label: 'المركات والموديلات',
        icon: Icons.directions_car_filled,
        color: const Color(0xFF8AC926),
        onTap: () => _push(context, const BrandsScreen(titled: true)),
      ),
      _SectionTile(
        label: 'الأعطال الشائعة',
        icon: Icons.report_problem,
        color: const Color(0xFFEF476F),
        onTap: () => _push(context, const FaultsScreen(titled: true)),
      ),
      _SectionTile(
        label: 'أدوات الفحص',
        icon: Icons.handyman,
        color: const Color(0xFF06D6A0),
        onTap: () => _push(context, const ToolsScreen(titled: true)),
      ),
      _SectionTile(
        label: 'أكواد OBD2',
        icon: Icons.qr_code_2,
        color: const Color(0xFFB388FF),
        onTap: () => _push(context, const ObdScreen(titled: true)),
      ),
      _SectionTile(
        label: 'حاسبة البطارية',
        icon: Icons.calculate,
        color: const Color(0xFFFFD166),
        onTap: () => _push(context, const BatteryCalculatorScreen()),
      ),
      _SectionTile(
        label: 'المفضلة',
        icon: Icons.star,
        color: const Color(0xFF118AB2),
        onTap: () => _push(context, const FavoritesScreen()),
      ),
    ];
    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      mainAxisSpacing: 10,
      crossAxisSpacing: 10,
      childAspectRatio: 1.5,
      children: tiles,
    );
  }
}

class _SectionTile extends StatelessWidget {
  final String label;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  const _SectionTile({
    required this.label,
    required this.icon,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(14),
      onTap: onTap,
      child: AppCard(
        child: Container(
          padding: const EdgeInsets.all(12),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: color, size: 30),
              const SizedBox(height: 8),
              Text(label,
                  style: const TextStyle(
                      fontWeight: FontWeight.bold, fontSize: 14)),
            ],
          ),
        ),
      ),
    );
  }
}

class MoreScreen extends StatelessWidget {
  const MoreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    void push(Widget screen) => Navigator.of(context).push(
          MaterialPageRoute(builder: (_) => screen),
        );

    return Scaffold(
      appBar: AppBar(title: const Text('المزيد')),
      body: ListView(
        children: [
          ListTile(
            leading: const Icon(Icons.directions_car_filled, color: AppTheme.orange),
            title: const Text('المركات والموديلات'),
            subtitle: const Text('44 ماركة ومشاكلها الكهربائية الشائعة',
                style: TextStyle(fontSize: 12)),
            trailing: const Icon(Icons.chevron_left, color: Colors.white38),
            onTap: () => push(const BrandsScreen(titled: true)),
          ),
          ListTile(
            leading: const Icon(Icons.handyman, color: AppTheme.orange),
            title: const Text('أدلة الفحص بالأدوات'),
            subtitle: const Text('الملتيميتر، فحص الألترنيتور، البطارية...',
                style: TextStyle(fontSize: 12)),
            trailing: const Icon(Icons.chevron_left, color: Colors.white38),
            onTap: () => push(const ToolsScreen(titled: true)),
          ),
          ListTile(
            leading: const Icon(Icons.qr_code_2, color: AppTheme.orange),
            title: const Text('أكواد الأعطال OBD2'),
            subtitle: const Text('دليل قراءة وشرح الأكواد بالعربية',
                style: TextStyle(fontSize: 12)),
            trailing: const Icon(Icons.chevron_left, color: Colors.white38),
            onTap: () => push(const ObdScreen(titled: true)),
          ),
          ListTile(
            leading: const Icon(Icons.calculate, color: AppTheme.orange),
            title: const Text('حاسبة صيانة البطارية'),
            subtitle: const Text('العمر المتبقي وحالة الشحن',
                style: TextStyle(fontSize: 12)),
            trailing: const Icon(Icons.chevron_left, color: Colors.white38),
            onTap: () => push(const BatteryCalculatorScreen()),
          ),
          ListTile(
            leading: const Icon(Icons.star, color: AppTheme.orange),
            title: const Text('المفضلة'),
            trailing: const Icon(Icons.chevron_left, color: Colors.white38),
            onTap: () => push(const FavoritesScreen()),
          ),
          const Divider(),
          const Padding(
            padding: EdgeInsets.all(16),
            child: Text(
              '«فني الكهرباء» — دليلك الكامل لكهرباء السيارات القديمة والحديثة وطرق إصلاحها. يعمل بدون إنترنت بالكامل، ومحتواه قابل للتحديث عبر API مستقبلًا.',
              style: TextStyle(color: Colors.white54, height: 1.6),
            ),
          ),
        ],
      ),
    );
  }
}
