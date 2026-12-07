class Part {
  final String id;
  final String name;
  final String nameEn;
  final String era; // classic | modern | both
  final String system; // charging | ignition | lighting | starting | sensors | control
  final String icon;
  final String image;
  final String cost;
  final List<String> brands;
  final List<String> function;
  final List<String> symptoms;
  final List<String> tools;
  final List<String> steps;
  final List<String> safety;

  const Part({
    required this.id,
    required this.name,
    required this.nameEn,
    required this.era,
    required this.system,
    required this.icon,
    required this.image,
    required this.cost,
    required this.brands,
    required this.function,
    required this.symptoms,
    required this.tools,
    required this.steps,
    required this.safety,
  });

  factory Part.fromJson(Map<String, dynamic> json) => Part(
        id: json['id'] as String,
        name: json['name'] as String,
        nameEn: json['nameEn'] as String? ?? '',
        era: json['era'] as String,
        system: json['system'] as String,
        icon: json['icon'] as String? ?? 'electric_bolt',
        image: json['image'] as String? ?? '',
        cost: json['cost'] as String? ?? '',
        brands: List<String>.from(json['brands'] ?? const []),
        function: List<String>.from(json['function'] ?? const []),
        symptoms: List<String>.from(json['symptoms'] ?? const []),
        tools: List<String>.from(json['tools'] ?? const []),
        steps: List<String>.from(json['steps'] ?? const []),
        safety: List<String>.from(json['safety'] ?? const []),
      );
}

class Brand {
  final String id;
  final String nameAr;
  final String nameEn;
  final String country;
  final String icon;
  final List<String> models;
  final List<String> electricalNotes;

  const Brand({
    required this.id,
    required this.nameAr,
    required this.nameEn,
    required this.country,
    required this.icon,
    required this.models,
    required this.electricalNotes,
  });

  factory Brand.fromJson(Map<String, dynamic> json) => Brand(
        id: json['id'] as String,
        nameAr: json['nameAr'] as String,
        nameEn: json['nameEn'] as String? ?? '',
        country: json['country'] as String? ?? '',
        icon: json['icon'] as String? ?? 'car',
        models: List<String>.from(json['models'] ?? const []),
        electricalNotes:
            List<String>.from(json['electricalNotes'] ?? const []),
      );
}

class Fault {
  final String id;
  final String name;
  final String icon;
  final String era;
  final List<String> causes;
  final List<String> checks;
  final List<String> solutions;
  final String cost;
  final List<String> relatedParts;

  const Fault({
    required this.id,
    required this.name,
    required this.icon,
    required this.era,
    required this.causes,
    required this.checks,
    required this.solutions,
    required this.cost,
    required this.relatedParts,
  });

  factory Fault.fromJson(Map<String, dynamic> json) => Fault(
        id: json['id'] as String,
        name: json['name'] as String,
        icon: json['icon'] as String? ?? 'build',
        era: json['era'] as String? ?? 'both',
        causes: List<String>.from(json['causes'] ?? const []),
        checks: List<String>.from(json['checks'] ?? const []),
        solutions: List<String>.from(json['solutions'] ?? const []),
        cost: json['cost'] as String? ?? '',
        relatedParts: List<String>.from(json['relatedParts'] ?? const []),
      );
}

class ObdCode {
  final String code;
  final String title;
  final String severity; // low | medium | high
  final String explanation;
  final List<String> commonFixes;

  const ObdCode({
    required this.code,
    required this.title,
    required this.severity,
    required this.explanation,
    required this.commonFixes,
  });

  factory ObdCode.fromJson(Map<String, dynamic> json) => ObdCode(
        code: json['code'] as String,
        title: json['title'] as String,
        severity: json['severity'] as String? ?? 'medium',
        explanation: json['explanation'] as String? ?? '',
        commonFixes: List<String>.from(json['commonFixes'] ?? const []),
      );
}

class Guide {
  final String id;
  final String name;
  final String icon;
  final String intro;
  final List<String> steps;
  final List<String> safety;

  const Guide({
    required this.id,
    required this.name,
    required this.icon,
    required this.intro,
    required this.steps,
    required this.safety,
  });

  factory Guide.fromJson(Map<String, dynamic> json) => Guide(
        id: json['id'] as String,
        name: json['name'] as String,
        icon: json['icon'] as String? ?? 'build',
        intro: json['intro'] as String? ?? '',
        steps: List<String>.from(json['steps'] ?? const []),
        safety: List<String>.from(json['safety'] ?? const []),
      );
}

class Tip {
  final String title;
  final String body;

  const Tip({required this.title, required this.body});

  factory Tip.fromJson(Map<String, dynamic> json) => Tip(
        title: json['title'] as String,
        body: json['body'] as String,
      );
}
