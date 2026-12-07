import 'package:flutter/material.dart';

import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';

class ObdScreen extends StatefulWidget {
  final bool titled;
  const ObdScreen({super.key, this.titled = false});

  @override
  State<ObdScreen> createState() => _ObdScreenState();
}

class _ObdScreenState extends State<ObdScreen> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: context.read<AppState>().obdQuery);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final codes = context.watch<AppState>().filteredObdCodes;
    return Scaffold(
      appBar: AppBar(title: const Text('أكواد الأعطال OBD2')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 10, 12, 8),
            child: TextField(
              controller: _controller,
              onChanged: context.read<AppState>().setObdQuery,
              decoration: const InputDecoration(
                hintText: 'ابحث بالكود (P0335) أو بالوصف...',
                prefixIcon: Icon(Icons.search),
              ),
            ),
          ),
          Expanded(
            child: codes.isEmpty
                ? const Center(
                    child: Text('لا توجد نتائج مطابقة',
                        style: TextStyle(color: Colors.white54)))
                : ListView.builder(
                    padding: const EdgeInsets.only(bottom: 12),
                    itemCount: codes.length,
                    itemBuilder: (context, i) {
                      final c = codes[i];
                      final color = severityColor(c.severity);
                      return AppCard(
                        child: ExpansionTile(
                          leading: Text(
                            c.code,
                            style: TextStyle(
                              color: color,
                              fontWeight: FontWeight.bold,
                              fontSize: 13,
                            ),
                          ),
                          title: Text(c.title,
                              style: const TextStyle(
                                  fontWeight: FontWeight.bold, fontSize: 14)),
                          subtitle: Text(severityLabels[c.severity] ?? '',
                              style: TextStyle(fontSize: 12, color: color)),
                          iconColor: AppTheme.orange,
                          collapsedIconColor: Colors.white54,
                          children: [
                            Padding(
                              padding:
                                  const EdgeInsets.fromLTRB(16, 0, 16, 16),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(c.explanation,
                                      style: const TextStyle(
                                          height: 1.6, fontSize: 14)),
                                  const SizedBox(height: 12),
                                  const Text('الحلول الشائعة:',
                                      style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          color: AppTheme.blue)),
                                  const SizedBox(height: 8),
                                  BulletList(items: c.commonFixes),
                                ],
                              ),
                            ),
                          ],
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
