import 'package:flutter/material.dart';

import '../data/models.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';
import 'parts_screen.dart';

class FaultsScreen extends StatefulWidget {
  final bool titled;
  const FaultsScreen({super.key, this.titled = false});

  @override
  State<FaultsScreen> createState() => _FaultsScreenState();
}

class _FaultsScreenState extends State<FaultsScreen> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: context.read<AppState>().query);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final faults = state.filteredFaults;

    return Scaffold(
      appBar: AppBar(title: Text(widget.titled ? 'الأعطال الشائعة' : 'الأعطال')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 10, 12, 8),
            child: TextField(
              controller: _controller,
              onChanged: state.setQuery,
              decoration: const InputDecoration(
                hintText: 'ابحث باسم العطل أو العَرَض...',
                prefixIcon: Icon(Icons.search),
              ),
            ),
          ),
          Expanded(
            child: faults.isEmpty
                ? const Center(
                    child: Text('لا توجد نتائج مطابقة',
                        style: TextStyle(color: Colors.white54)))
                : ListView.builder(
                    itemCount: faults.length,
                    itemBuilder: (context, i) {
                      final f = faults[i];
                      return AppCard(
                        child: ListTile(
                          leading: HeroIcon(icon: f.icon, size: 46),
                          title: Text(f.name,
                              style: const TextStyle(
                                  fontWeight: FontWeight.bold)),
                          subtitle: Text(f.cost,
                              style: const TextStyle(
                                  fontSize: 12, color: Colors.white54)),
                          trailing: const Icon(Icons.chevron_left,
                              color: Colors.white38),
                          onTap: () => Navigator.of(context).push(
                            MaterialPageRoute(
                                builder: (_) => FaultDetailScreen(fault: f)),
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

class FaultDetailScreen extends StatelessWidget {
  final Fault fault;
  const FaultDetailScreen({super.key, required this.fault});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final related = state.parts
        .where((p) => fault.relatedParts.contains(p.id))
        .toList();

    return Scaffold(
      appBar: AppBar(
        title: Text(fault.name, overflow: TextOverflow.ellipsis),
        actions: [FavoriteToggle(keyId: 'fault:${fault.id}')],
      ),
      body: ListView(
        padding: const EdgeInsets.all(12),
        children: [
          ZoomableImage(image: '', icon: fault.icon),
          const SizedBox(height: 12),
          if (fault.causes.isNotEmpty)
            SectionCard(
              title: 'الأسباب المحتملة',
              icon: Icons.help_outline,
              color: const Color(0xFFEF476F),
              child: BulletList(items: fault.causes),
            ),
          if (fault.checks.isNotEmpty)
            SectionCard(
              title: 'طريقة الفحص خطوة بخطوة',
              icon: Icons.fact_check_outlined,
              color: AppTheme.blue,
              child: BulletList(items: fault.checks, numbered: true),
            ),
          if (fault.solutions.isNotEmpty)
            SectionCard(
              title: 'الحلول',
              icon: Icons.build_circle_outlined,
              color: const Color(0xFF06D6A0),
              child: BulletList(items: fault.solutions, numbered: true),
            ),
          if (fault.cost.isNotEmpty)
            SectionCard(
              title: 'متوسط تكلفة الإصلاح',
              icon: Icons.payments_outlined,
              color: const Color(0xFF06D6A0),
              child: Text(fault.cost,
                  style: const TextStyle(
                      fontWeight: FontWeight.bold, fontSize: 15)),
            ),
          if (related.isNotEmpty)
            SectionCard(
              title: 'قطع مرتبطة',
              icon: Icons.link,
              child: Wrap(
                spacing: 8,
                runSpacing: 4,
                children: [
                  for (final p in related)
                    ActionChip(
                      avatar: Icon(iconFor(p.icon),
                          size: 18, color: AppTheme.orange),
                      label: Text(p.name, style: const TextStyle(fontSize: 12)),
                      onPressed: () => Navigator.of(context).push(
                        MaterialPageRoute(
                            builder: (_) => PartDetailScreen(part: p)),
                      ),
                    ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
