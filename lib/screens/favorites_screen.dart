import 'package:flutter/material.dart';

import '../state/app_state.dart';
import '../widgets/common_widgets.dart';
import 'faults_screen.dart';
import 'parts_screen.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final parts = state.favoriteParts;
    final faults = state.favoriteFaults;
    final empty = parts.isEmpty && faults.isEmpty;

    return Scaffold(
      appBar: AppBar(title: const Text('المفضلة')),
      body: empty
          ? const Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.star_border, size: 48, color: Colors.white24),
                  SizedBox(height: 12),
                  Text('لم تضف شيئًا للمفضلة بعد',
                      style: TextStyle(color: Colors.white54)),
                ],
              ),
            )
          : ListView(
              padding: const EdgeInsets.only(top: 8, bottom: 12),
              children: [
                if (parts.isNotEmpty) ...[
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                    child: Text('القطع',
                        style: TextStyle(fontWeight: FontWeight.bold)),
                  ),
                  for (final p in parts)
                    AppCard(
                      child: ListTile(
                        leading: HeroIcon(icon: p.icon, size: 42),
                        title: Text(p.name),
                        trailing:
                            const Icon(Icons.chevron_left, color: Colors.white38),
                        onTap: () => Navigator.of(context).push(
                          MaterialPageRoute(
                              builder: (_) => PartDetailScreen(part: p)),
                        ),
                      ),
                    ),
                ],
                if (faults.isNotEmpty) ...[
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                    child: Text('الأعطال',
                        style: TextStyle(fontWeight: FontWeight.bold)),
                  ),
                  for (final f in faults)
                    AppCard(
                      child: ListTile(
                        leading: HeroIcon(icon: f.icon, size: 42),
                        title: Text(f.name),
                        trailing:
                            const Icon(Icons.chevron_left, color: Colors.white38),
                        onTap: () => Navigator.of(context).push(
                          MaterialPageRoute(
                              builder: (_) => FaultDetailScreen(fault: f)),
                        ),
                      ),
                    ),
                ],
              ],
            ),
    );
  }
}
