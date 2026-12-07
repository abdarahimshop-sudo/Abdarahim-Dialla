import 'package:flutter/material.dart';

import '../data/models.dart';
import '../state/app_state.dart';
import '../widgets/common_widgets.dart';

class ToolsScreen extends StatelessWidget {
  final bool titled;
  const ToolsScreen({super.key, this.titled = false});

  @override
  Widget build(BuildContext context) {
    final guides = context.watch<AppState>().guides;
    return Scaffold(
      appBar: AppBar(title: const Text('أدلة الفحص بالأدوات')),
      body: ListView.builder(
        padding: const EdgeInsets.only(top: 8, bottom: 12),
        itemCount: guides.length,
        itemBuilder: (context, i) {
          final g = guides[i];
          return AppCard(
            child: ListTile(
              leading: HeroIcon(icon: g.icon, size: 46),
              title: Text(g.name,
                  style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text(g.intro,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontSize: 12, color: Colors.white54)),
              trailing:
                  const Icon(Icons.chevron_left, color: Colors.white38),
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute(
                    builder: (_) => GuideDetailScreen(guide: g)),
              ),
            ),
          );
        },
      ),
    );
  }
}

class GuideDetailScreen extends StatelessWidget {
  final Guide guide;
  const GuideDetailScreen({super.key, required this.guide});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(guide.name)),
      body: ListView(
        padding: const EdgeInsets.all(12),
        children: [
          Center(child: ZoomableImage(image: '', icon: guide.icon)),
          const SizedBox(height: 12),
          SectionCard(
            title: 'مقدمة',
            icon: Icons.info_outline,
            color: AppTheme.blue,
            child: Text(guide.intro,
                style: const TextStyle(height: 1.6, fontSize: 14)),
          ),
          SectionCard(
            title: 'خطوات الفحص',
            icon: Icons.format_list_numbered,
            child: BulletList(items: guide.steps, numbered: true),
          ),
          SectionCard(
            title: 'نصائح الأمان',
            icon: Icons.warning_amber_rounded,
            color: const Color(0xFFFFD166),
            child: BulletList(items: guide.safety),
          ),
        ],
      ),
    );
  }
}
