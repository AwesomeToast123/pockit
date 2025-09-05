import 'package:flutter/material.dart';
import 'package:pockit/common/themes.dart';
import 'package:syncfusion_flutter_gauges/gauges.dart';

class BarGaugeWidgetCustom extends StatelessWidget {
  const BarGaugeWidgetCustom({
    required this.amount,
    required this.percent,
    super.key,
  });

  final double amount;
  final double percent;

  @override
  Widget build(BuildContext context) {
    return SfLinearGauge(
      ranges: [
        LinearGaugeRange(startValue: 0, endValue: 50, color: pockitGreen),
      ],
    );
  }
}
