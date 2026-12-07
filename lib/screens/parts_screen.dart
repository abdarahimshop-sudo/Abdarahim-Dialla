import 'package:flutter/material.dart';

import '../data/models.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';
import 'part_detail_screen.dart';

class PartsScreen extends StatefulWidget {
  final String initialEra;
  final bool titled;

  const PartsScreen({super.key, this.initialEra = 'all', this.titled = false});

  @override
  State<PartsScreen> createState() => _PartsScreenState();
}

class _PartsScreenState extends State<PartsScreen> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: context.read<AppState>().query);
    if (widget.initialEra != 'all') {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        context.read<AppState>().setEraFilter(widget.initialEra);
      });
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final parts = state.filteredParts;
    final brands = state.brands;

    final list = ListView.builder(
      padding: const EdgeInsets.only(bottom: 12),
      itemCount: parts.length,
      itemBuilder: (context, i) {
        final p = parts[i];
        return AppCard(
          child: ListTile(
            leading: HeroIcon(icon: p.icon, size: 46),
            title: Text(p.name,
                style: const TextStyle(fontWeight: FontWeight.bold)),
            subtitle: Text(
              '${systemLabels[p.system] ?? p.system} • ${_eraLabel(p.era)}',
              style: const TextStyle(fontSize: 12, color: Colors.white54),
            ),
            trailing: const Icon(Icons.chevron_left, color: Colors.white38),
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => PartDetailScreen(part: p)),
            ),
          ),
        );
      },
    );

    return Scaffold(
      appBar: AppBar(title: Text(widget.titled ? 'القطع الكهربائية' : 'القطع')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 10, 12, 4),
            child: TextField(
              controller: _controller,
              onChanged: state.setQuery,
              decoration: const InputDecoration(
                hintText: 'ابحث باسم القطعة أو العَرَض أو العطل...',
                prefixIcon: Icon(Icons.search),
              ),
            ),
          ),
          SizedBox(
            width: double.infinity,
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: ChipSelect(
                values: const ['all', 'classic', 'modern'],
                selected: state.eraFilter,
                labels: eraLabels,
                onSelect: state.setEraFilter,
              ),
            ),
          ),
          SizedBox(
            width: double.infinity,
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: ChipSelect(
                values: ['all', 'charging', 'ignition', 'lighting', 'starting', 'sensors', 'control'],
                selected: state.systemFilter,
                labels: systemLabels,
                onSelect: state.setSystemFilter,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            child: Row(
              children: [
                const Icon(Icons.directions_car,
                    size: 18, color: AppTheme.blue),
                const SizedBox(width: 8),
                Expanded(
                  child: DropdownButton<String>(
                    value: state.brandFilter,
                    isExpanded: true,
                    underline: const SizedBox.shrink(),
                    dropdownColor: AppTheme.surface,
                    hint: const Text('كل الماركات',
                        style: TextStyle(fontSize: 13)),
                    items: [
                      const DropdownMenuItem(
                          value: 'all', child: Text('كل الماركات')),
                      ...brands.map((b) =>
                          DropdownMenuItem(value: b, child: Text(b))),
                    ],
                    onChanged: (v) {
                      if (v != null) state.setBrandFilter(v);
                    },
                  ),
                ),
                IconButton(
                  tooltip: 'إعادة ضبط الفلاتر',
                  icon: const Icon(Icons.filter_alt_off_outlined,
                      size: 20, color: Colors.white54),
                  onPressed: () {
                    state.resetFilters();
                    _controller.clear();
                  },
                ),
              ],
            ),
          ),
          Expanded(
            child: parts.isEmpty
                ? const Center(
                    child: Text('لا توجد نتائج مطابقة',
                        style: TextStyle(color: Colors.white54)))
                : list,
          ),
        ],
      ),
    );
  }

  String _eraLabel(String era) {
    switch (era) {
      case 'classic':
        return 'قديمة';
      case 'modern':
        return 'حديثة';
      default:
        return 'قديمة وحديثة';
    }
  }
}

class PartDetailScreen extends StatelessWidget {
  final Part part;
  const PartDetailScreen({super.key, required this.part});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(part.name, overflow: TextOverflow.ellipsis),
        actions: [
          FavoriteToggle(keyId: 'part:${part.id}'),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(12),
        children: [
          ZoomableImage(image: part.image, icon: part.icon),
          const SizedBox(height: 4),
          Center(
            child: Text(
              part.nameEn,
              style: const TextStyle(color: Colors.white38, fontSize: 13),
            ),
          ),
          const SizedBox(height: 12),
          if (part.function.isNotEmpty)
            SectionCard(
              title: 'الوظيفة',
              icon: Icons.info_outline,
              child: BulletList(items: part.function),
            ),
          if (part.symptoms.isNotEmpty)
            SectionCard(
              title: 'أعراض التلف',
              icon: Icons.report_problem_outlined,
              color: const Color(0xFFEF476F),
              child: BulletList(items: part.symptoms),
            ),
          if (part.tools.isNotEmpty)
            SectionCard(
              title: 'أدوات الفحص',
              icon: Icons.handyman_outlined,
              color: AppTheme.blue,
              child: BulletList(items: part.tools),
            ),
          if (part.steps.isNotEmpty)
            SectionCard(
              title: 'خطوات الفحص والإصلاح',
              icon: Icons.format_list_numbered,
              child: BulletList(items: part.steps, numbered: true),
            ),
          if (part.safety.isNotEmpty)
            SectionCard(
              title: 'نصائح الأمان',
              icon: Icons.warning_amber_rounded,
              color: const Color(0xFFFFD166),
              child: BulletList(items: part.safety),
            ),
          if (part.cost.isNotEmpty)
            SectionCard(
              title: 'متوسط تكلفة الإصلاح',
              icon: Icons.payments_outlined,
              color: const Color(0xFF06D6A0),
              child: Text(part.cost,
                  style: const TextStyle(
                      fontWeight: FontWeight.bold, fontSize: 15)),
            ),
        ],
      ),
    );
  }
}
