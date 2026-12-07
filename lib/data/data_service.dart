import 'dart:convert';

import 'package:flutter/services.dart' show rootBundle;

import 'models.dart';

/// تحميل بيانات التطبيق من ملفات JSON محلية (يعمل بدون إنترنت).
/// مستقبلًا يمكن استبدال rootBundle بطلب API مع كاش محلي.
class DataService {
  Future<List<T>> _load<T>(
    String asset,
    T Function(Map<String, dynamic>) fromJson,
  ) async {
    final raw = await rootBundle.loadString('assets/data/$asset');
    final list = json.decode(raw) as List<dynamic>;
    return list
        .map((e) => fromJson(Map<String, dynamic>.from(e as Map)))
        .toList();
  }

  Future<List<Brand>> loadBrands() => _load('brands.json', Brand.fromJson);

  Future<List<Part>> loadParts() => _load('parts.json', Part.fromJson);

  Future<List<Fault>> loadFaults() => _load('faults.json', Fault.fromJson);

  Future<List<ObdCode>> loadObdCodes() => _load('obd_codes.json', ObdCode.fromJson);

  Future<List<Guide>> loadGuides() => _load('guides.json', Guide.fromJson);

  Future<List<Tip>> loadTips() => _load('tips.json', Tip.fromJson);
}
