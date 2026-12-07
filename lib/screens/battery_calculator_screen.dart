import 'package:flutter/material.dart';

import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';

class BatteryCalculatorScreen extends StatefulWidget {
  const BatteryCalculatorScreen({super.key});

  @override
  State<BatteryCalculatorScreen> createState() =>
      _BatteryCalculatorScreenState();
}

class _BatteryCalculatorScreenState extends State<BatteryCalculatorScreen> {
  double _voltage = 12.6;
  double _temp = 25;
  double _age = 6;

  @override
  Widget build(BuildContext context) {
    final result = estimateBattery(
      restingVoltage: _voltage,
      temperatureC: _temp,
      ageMonths: _age.round(),
    );

    return Scaffold(
      appBar: AppBar(title: const Text('حاسبة صيانة البطارية')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _Slider(
            label: 'جهد البطارية (راحة)',
            value: _voltage,
            min: 10.5,
            max: 13.0,
            divisions: 50,
            display: '${_voltage.toStringAsFixed(2)} فولت',
            onChanged: (v) => setState(() => _voltage = v),
          ),
          _Slider(
            label: 'درجة الحرارة',
            value: _temp,
            min: -10,
            max: 55,
            divisions: 65,
            display: '${_temp.round()}° م',
            onChanged: (v) => setState(() => _temp = v),
          ),
          _Slider(
            label: 'عمر البطارية',
            value: _age,
            min: 0,
            max: 60,
            divisions: 60,
            display: '${_age.round()} شهرًا',
            onChanged: (v) => setState(() => _age = v),
          ),
          const SizedBox(height: 12),
          AppCard(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  Text(
                    result.voltageVerdict,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  const SizedBox(height: 16),
                  TweenAnimationBuilder<double>(
                    tween: Tween(begin: 0, end: result.stateOfCharge),
                    duration: const Duration(milliseconds: 500),
                    builder: (context, value, _) =>
                        LinearProgressIndicator(
                      value: value,
                      minHeight: 12,
                      borderRadius: BorderRadius.circular(8),
                      backgroundColor: AppTheme.surfaceHigh,
                      color: result.stateOfCharge > 0.6
                          ? const Color(0xFF06D6A0)
                          : result.stateOfCharge > 0.3
                              ? AppTheme.orange
                              : Colors.redAccent,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'حالة الشحن: ${(result.stateOfCharge * 100).round()}%',
                    style: const TextStyle(fontSize: 14),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    result.remainingMonths <= 0
                        ? 'العمر التشغيلي انتهى تقريبًا — استبدل البطارية'
                        : 'العمر المتبقي المتوقع: حوالي ${result.remainingMonths} شهرًا',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      color: result.remainingMonths <= 0
                          ? Colors.redAccent
                          : const Color(0xFF06D6A0),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          const AppCard(
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('كيف تقيس الجهد الصحيح؟',
                      style: TextStyle(fontWeight: FontWeight.bold)),
                  SizedBox(height: 8),
                  Text(
                    'اترك السيارة مطفأة ساعتين على الأقل ثم قس جهد طرفي البطارية بالملتيميتر. هذا هو «جهد الراحة» الذي يعكس حالة الشحن الفعلية. القياس بعد التشغيل مباشرة يعطي قراءة مضللة.',
                    style: TextStyle(height: 1.6, fontSize: 13,
                        color: Colors.white70),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Slider extends StatelessWidget {
  final String label;
  final double value;
  final double min;
  final double max;
  final int divisions;
  final String display;
  final ValueChanged<double> onChanged;

  const _Slider({
    required this.label,
    required this.value,
    required this.min,
    required this.max,
    required this.divisions,
    required this.display,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(label,
                style: const TextStyle(fontWeight: FontWeight.bold)),
            Text(display, style: const TextStyle(color: AppTheme.blue)),
          ],
        ),
        SliderTheme(
          data: SliderTheme.of(context).copyWith(
            activeTrackColor: AppTheme.orange,
            thumbColor: AppTheme.orange,
            inactiveTrackColor: AppTheme.surfaceHigh,
          ),
          child: Slider(
            value: value,
            min: min,
            max: max,
            divisions: divisions,
            onChanged: onChanged,
          ),
        ),
      ],
    );
  }
}
