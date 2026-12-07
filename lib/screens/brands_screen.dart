import 'package:flutter/material.dart';

import '../data/models.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';
import 'parts_screen.dart';

class BrandsScreen extends StatefulWidget {
  final bool titled;

  const BrandsScreen({super.key, this.titled = false});

  @override
  State<BrandsScreen> createState() => _BrandsScreenState();
}

class _BrandsScreenState extends State<BrandsScreen> {
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final q = _query.trim().toLowerCase();
    final brands = state.brandsCatalog.where((b) {
      if (q.isEmpty) return true;
      return b.nameAr.toLowerCase().contains(q) ||
          b.nameEn.toLowerCase().contains(q) ||
          b.country.toLowerCase().contains(q) ||
          b.models.any((m) => m.toLowerCase().contains(q));
    }).toList();

    return Scaffold(
      appBar:
          AppBar(title: Text(widget.titled ? 'المركات والموديلات' : 'المركات')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 10, 12, 4),
            child: TextField(
              onChanged: (v) => setState(() => _query = v),
              decoration: const InputDecoration(
                hintText: 'ابحث باسم الماركة أو الموديل أو الدولة...',
                prefixIcon: Icon(Icons.search),
              ),
            ),
          ),
          Expanded(
            child: brands.isEmpty
                ? const Center(
                    child: Text('لا توجد نتائج',
                        style: TextStyle(color: Colors.white54)))
                : ListView.builder(
                    padding: const EdgeInsets.only(bottom: 12),
                    itemCount: brands.length,
                    itemBuilder: (context, i) =>
                        _BrandTile(brand: brands[i]),
                  ),
          ),
        ],
      ),
    );
  }
}

class _BrandTile extends StatelessWidget {
  final Brand brand;

  const _BrandTile({required this.brand});

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: ListTile(
        leading: HeroIcon(icon: brand.icon, size: 46),
        title: Text(brand.nameAr,
            style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(
          '${brand.nameEn} • ${brand.country} • ${brand.models.length} موديل',
          style: const TextStyle(fontSize: 12, color: Colors.white54),
        ),
        trailing: const Icon(Icons.chevron_left, color: Colors.white38),
        onTap: () => Navigator.of(context).push(
          MaterialPageRoute(builder: (_) => BrandDetailScreen(brand: brand)),
        ),
      ),
    );
  }
}

class BrandDetailScreen extends StatelessWidget {
  final Brand brand;

  const BrandDetailScreen({super.key, required this.brand});

  bool _hasParts(AppState state) =>
      state.parts.any((p) => p.brands.contains(brand.nameAr));

  void _filterParts(BuildContext context) {
    final state = context.read<AppState>();
    state.resetFilters();
    state.setBrandFilter(brand.nameAr);
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => const PartsScreen(titled: true)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(brand.nameAr),
        actions: [
          if (_hasParts(context.watch<AppState>()))
            IconButton(
              icon: const Icon(Icons.filter_alt_outlined),
              tooltip: 'عرض قطع هذه الماركة',
              onPressed: () => _filterParts(context),
            ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.only(bottom: 24),
        children: [
          ZoomableImage(image: '', icon: brand.icon),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(brand.nameEn,
                    style: const TextStyle(
                        color: AppTheme.blue, fontSize: 14)),
                const SizedBox(height: 4),
                Row(
                  children: [
                    const Icon(Icons.public, size: 15, color: Colors.white54),
                    const SizedBox(width: 6),
                    Text(brand.country,
                        style: const TextStyle(color: Colors.white54)),
                  ],
                ),
                const SizedBox(height: 16),
              ],
            ),
          ),
          SectionCard(
            title: 'الموديلات الشائعة',
            icon: Icons.directions_car,
            color: AppTheme.blue,
            child: Wrap(
              spacing: 8,
              runSpacing: 8,
              children: brand.models
                  .map((m) => Chip(
                        label: Text(m, style: const TextStyle(fontSize: 13)),
                        backgroundColor: AppTheme.surfaceHigh,
                        side: BorderSide(
                            color: Colors.white.withOpacity(0.1)),
                      ))
                  .toList(),
            ),
          ),
          SectionCard(
            title: 'مشاكل كهربائية شائعة في هذه الماركة',
            icon: Icons.warning_amber_rounded,
            color: AppTheme.orange,
            child: BulletList(items: brand.electricalNotes),
          ),
          if (_hasParts(context.watch<AppState>()))
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: OutlinedButton.icon(
                onPressed: () => _filterParts(context),
                icon: const Icon(Icons.electrical_services),
                label: Text('عرض قطع ماركة ${brand.nameAr}'),
              ),
            ),
        ],
      ),
    );
  }
}
