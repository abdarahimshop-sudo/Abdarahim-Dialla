import 'package:flutter/material.dart';

import '../state/app_state.dart';
import '../theme/app_theme.dart';

const Map<String, IconData> appIcons = {
  'bolt': Icons.bolt,
  'spark': Icons.flash_on,
  'capacitor': Icons.settings_input_component,
  'transform': Icons.electrical_services,
  'cable': Icons.cable,
  'compass': Icons.explore,
  'key': Icons.key,
  'power': Icons.power_settings_new,
  'power_off': Icons.power_off,
  'sensor': Icons.sensors,
  'wind': Icons.air,
  'chip': Icons.memory,
  'network': Icons.lan,
  'lightbulb': Icons.lightbulb,
  'battery': Icons.battery_charging_full,
  'battery_alert': Icons.battery_alert,
  'battery_saver': Icons.battery_saver,
  'battery_full': Icons.battery_full,
  'warning': Icons.warning_amber_rounded,
  'local_fire_department': Icons.local_fire_department,
  'nights_stay': Icons.nightlight_round,
  'touch_app': Icons.touch_app,
  'build': Icons.build,
  'speed': Icons.speed,
  'troubleshoot': Icons.troubleshoot,
  'car': Icons.directions_car,
  'classic': Icons.history_edu,
  'list': Icons.list_alt,
  'code': Icons.qr_code_2,
  'calc': Icons.calculate,
  'star': Icons.star,
  'info': Icons.info_outline,
  'tools': Icons.handyman,
  'search': Icons.search,
};

IconData iconFor(String key) => appIcons[key] ?? Icons.electric_bolt;

class AppCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry? padding;
  const AppCard({super.key, required this.child, this.padding});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: AppTheme.surface,
      elevation: 0,
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: BorderSide(color: Colors.white.withOpacity(0.06)),
      ),
      child: padding == null
          ? child
          : Padding(padding: padding!, child: child),
    );
  }
}

class HeroIcon extends StatelessWidget {
  final String icon;
  final double size;
  const HeroIcon({super.key, required this.icon, this.size = 64});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: LinearGradient(
          colors: [
            AppTheme.orange.withOpacity(0.25),
            AppTheme.blue.withOpacity(0.2),
          ],
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
        ),
        border: Border.all(color: AppTheme.orange.withOpacity(0.5)),
      ),
      child: Icon(iconFor(icon), color: AppTheme.orange, size: size * 0.5),
    );
  }
}

class ZoomableImage extends StatelessWidget {
  final String image;
  final String icon;
  const ZoomableImage({super.key, required this.image, required this.icon});

  @override
  Widget build(BuildContext context) {
    final child = image.isNotEmpty
        ? Image.asset(image, fit: BoxFit.cover,
            errorBuilder: (_, __, ___) => HeroIcon(icon: icon, size: 120))
        : HeroIcon(icon: icon, size: 120);
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: SizedBox(
        height: 160,
        width: double.infinity,
        child: Center(
          child: InteractiveViewer(
            maxScale: 4,
            child: image.isNotEmpty
                ? SizedBox(
                    width: double.infinity, height: double.infinity, child: child)
                : child,
          ),
        ),
      ),
    );
  }
}

class SectionCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final Color? color;
  final Widget child;

  const SectionCard({
    super.key,
    required this.title,
    required this.icon,
    required this.child,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, size: 20, color: color ?? AppTheme.orange),
                const SizedBox(width: 8),
                Text(
                  title,
                  style: TextStyle(
                    color: color ?? AppTheme.orange,
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                  ),
                ),
              ],
            ),
            const Divider(height: 18),
            child,
          ],
        ),
      ),
    );
  }
}

class BulletList extends StatelessWidget {
  final List<String> items;
  final bool numbered;
  const BulletList({super.key, required this.items, this.numbered = false});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (var i = 0; i < items.length; i++)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  margin: const EdgeInsets.only(top: 3),
                  width: numbered ? 22 : 8,
                  height: numbered ? 22 : 8,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    shape: numbered ? BoxShape.circle : BoxShape.rectangle,
                    borderRadius: numbered ? null : BorderRadius.circular(3),
                    color: numbered
                        ? AppTheme.blue.withOpacity(0.2)
                        : AppTheme.orange.withOpacity(0.7),
                  ),
                  child: numbered
                      ? Text(
                          '${i + 1}',
                          style: const TextStyle(
                              fontSize: 12,
                              color: Colors.white,
                              fontWeight: FontWeight.bold),
                        )
                      : null,
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    items[i],
                    style: const TextStyle(
                        height: 1.5, fontSize: 14, color: Colors.white),
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}

class FavoriteToggle extends StatelessWidget {
  final String keyId;
  const FavoriteToggle({super.key, required this.keyId});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final fav = state.isFavorite(keyId);
    return IconButton(
      icon: Icon(
        fav ? Icons.star_rounded : Icons.star_border_rounded,
        color: fav ? AppTheme.orange : Colors.white54,
      ),
      onPressed: () => state.toggleFavorite(keyId),
    );
  }
}

class ChipSelect extends StatelessWidget {
  final List<String> values;
  final String selected;
  final Map<String, String> labels;
  final ValueChanged<String> onSelect;

  const ChipSelect({
    super.key,
    required this.values,
    required this.selected,
    required this.labels,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 4,
      children: values
          .map(
            (v) => ChoiceChip(
              label: Text(labels[v] ?? v),
              selected: selected == v,
              onSelected: (_) => onSelect(v),
            ),
          )
          .toList(),
    );
  }
}

const eraLabels = {'all': 'الكل', 'classic': 'سيارات قديمة', 'modern': 'سيارات حديثة'};

const systemLabels = {
  'all': 'كل الأنظمة',
  'charging': 'الشحن',
  'ignition': 'الإشعال',
  'lighting': 'الإضاءة',
  'starting': 'البدء',
  'sensors': 'الحساسات',
  'control': 'التحكم',
};

const severityLabels = {'low': 'بسيط', 'medium': 'متوسط', 'high': 'خطير'};

Color severityColor(String severity) {
  switch (severity) {
    case 'high':
      return Colors.redAccent;
    case 'medium':
      return AppTheme.orange;
    default:
      return AppTheme.blue;
  }
}
