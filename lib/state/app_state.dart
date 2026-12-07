import 'dart:math';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../data/data_service.dart';
import '../data/models.dart';

class AppState extends ChangeNotifier {
  final DataService _data = DataService();

  List<Brand> brandsCatalog = [];
  List<Part> parts = [];
  List<Fault> faults = [];
  List<ObdCode> obdCodes = [];
  List<Guide> guides = [];
  List<Tip> tips = [];

  Set<String> _favorites = {};

  String query = '';
  String eraFilter = 'all'; // all | classic | modern
  String systemFilter = 'all';
  String brandFilter = 'all';
  String obdQuery = '';

  bool loaded = false;

  Future<void> init() async {
    final results = await Future.wait([
      _data.loadBrands(),
      _data.loadParts(),
      _data.loadFaults(),
      _data.loadObdCodes(),
      _data.loadGuides(),
      _data.loadTips(),
      SharedPreferences.getInstance(),
    ]);
    brandsCatalog = results[0] as List<Brand>;
    parts = results[1] as List<Part>;
    faults = results[2] as List<Fault>;
    obdCodes = results[3] as List<ObdCode>;
    guides = results[4] as List<Guide>;
    tips = results[5] as List<Tip>;
    final prefs = results[6] as SharedPreferences;
    _favorites = (prefs.getStringList('favorites') ?? []).toSet();
    loaded = true;
    notifyListeners();
  }

  Tip get tipOfTheDay {
    if (tips.isEmpty) return const Tip(title: '', body: '');
    final day = DateTime.now().difference(DateTime(2024)).inDays;
    return tips[day % tips.length];
  }

  List<String> get brands {
    final set = <String>{};
    for (final b in brandsCatalog) {
      set.add(b.nameAr);
    }
    final list = set.toList()..sort();
    return list;
  }

  List<Part> get filteredParts {
    return parts.where((p) {
      if (eraFilter != 'all' && p.era != eraFilter && p.era != 'both') {
        return false;
      }
      if (systemFilter != 'all' && p.system != systemFilter) return false;
      if (brandFilter != 'all' && !p.brands.contains(brandFilter)) return false;
      if (query.trim().isEmpty) return true;
      final q = query.trim().toLowerCase();
      return p.name.toLowerCase().contains(q) ||
          p.nameEn.toLowerCase().contains(q) ||
          p.symptoms.any((s) => s.toLowerCase().contains(q)) ||
          p.function.any((s) => s.toLowerCase().contains(q));
    }).toList();
  }

  List<Fault> get filteredFaults {
    if (query.trim().isEmpty) return faults;
    final q = query.trim().toLowerCase();
    return faults
        .where((f) =>
            f.name.toLowerCase().contains(q) ||
            f.causes.any((s) => s.toLowerCase().contains(q)))
        .toList();
  }

  List<ObdCode> get filteredObdCodes {
    if (obdQuery.trim().isEmpty) return obdCodes;
    final q = obdQuery.trim().toLowerCase();
    return obdCodes
        .where((c) =>
            c.code.toLowerCase().contains(q) ||
            c.title.toLowerCase().contains(q) ||
            c.explanation.toLowerCase().contains(q))
        .toList();
  }

  bool isFavorite(String key) => _favorites.contains(key);

  void toggleFavorite(String key) {
    if (!_favorites.remove(key)) _favorites.add(key);
    _persist();
    notifyListeners();
  }

  List<Part> get favoriteParts =>
      parts.where((p) => _favorites.contains('part:${p.id}')).toList();

  List<Fault> get favoriteFaults =>
      faults.where((f) => _favorites.contains('fault:${f.id}')).toList();

  Future<void> _persist() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList('favorites', _favorites.toList());
  }

  void setQuery(String value) {
    query = value;
    notifyListeners();
  }

  void setObdQuery(String value) {
    obdQuery = value;
    notifyListeners();
  }

  void setEraFilter(String value) {
    eraFilter = value;
    notifyListeners();
  }

  void setSystemFilter(String value) {
    systemFilter = value;
    notifyListeners();
  }

  void setBrandFilter(String value) {
    brandFilter = value;
    notifyListeners();
  }

  void resetFilters() {
    eraFilter = 'all';
    systemFilter = 'all';
    brandFilter = 'all';
    query = '';
    notifyListeners();
  }
}

class BatteryEstimate {
  final double stateOfCharge; // 0..1
  final int remainingMonths;
  final String voltageVerdict;

  BatteryEstimate({
    required this.stateOfCharge,
    required this.remainingMonths,
    required this.voltageVerdict,
  });
}

/// حاسبة عمر البطارية: تقدير مبسط بناءً على الجهد المقاس ودرجة الحرارة والعمر.
BatteryEstimate estimateBattery({
  required double restingVoltage,
  required double temperatureC,
  required int ageMonths,
}) {
  double soc;
  String verdict;
  if (restingVoltage >= 12.6) {
    soc = 1;
    verdict = 'البطارية مشحونة بالكامل — الحالة ممتازة';
  } else if (restingVoltage >= 12.4) {
    soc = 0.75;
    verdict = 'شحن جيد — يُفضَّل شحن كامل قريبًا';
  } else if (restingVoltage >= 12.2) {
    soc = 0.5;
    verdict = 'البطارية نصف مشحونة — اشحنها في أقرب فرصة';
  } else if (restingVoltage >= 12.0) {
    soc = 0.25;
    verdict = 'شحن منخفض — قد تتلف البطارية بالتفريغ الطويل';
  } else {
    soc = 0;
    verdict = 'تفريغ شديد — جهد قاتل للبطارية، اشحنها فورًا أو استبدلها';
  }

  final baseRemaining = max(0, 48 - ageMonths).toDouble();

  // كل 10 درجات فوق 25°م تُقلّل العمر المتبقي إلى النصف تقريبًا.
  final overheatYears = temperatureC > 25 ? (temperatureC - 25) / 10 : 0.0;
  final tempFactor = pow(0.5, overheatYears).toDouble();

  // البرودة الشديدة تقلل القدرة الفعلية مؤقتًا.
  final coldFactor = temperatureC < 0 ? 0.7 : 1.0;

  final months = (baseRemaining * soc * tempFactor * coldFactor)
      .clamp(0, 60)
      .round();

  return BatteryEstimate(
    stateOfCharge: soc,
    remainingMonths: months,
    voltageVerdict: verdict,
  );
}
