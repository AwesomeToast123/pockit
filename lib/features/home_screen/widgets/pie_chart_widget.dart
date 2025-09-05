import 'package:flutter/material.dart';
import 'package:pie_chart/pie_chart.dart';

class PieChartWidget extends StatefulWidget {
  const PieChartWidget({
    required this.price,
    required this.daysExpended,
    super.key,
  });

  final double price;
  final int daysExpended;

  @override
  State<PieChartWidget> createState() => _PieChartWidgetState();
}

class _PieChartWidgetState extends State<PieChartWidget> {
  @override
  Widget build(BuildContext context) {
    Map<String, double> dataMap = {
      "Flutter": 5,
      "React": 3,
      "Xamarin": 2,
      "Ionic": 2,
    };

    return Container(
      height: 350,
      width: 500,
      decoration: BoxDecoration(border: Border.all(color: Colors.black)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.all(10),
            child: Text("Expenses Structure", style: TextStyle(fontSize: 20)),
          ),
          Padding(
            padding: EdgeInsets.all(10),
            child: Text(
              "Last" + " " + widget.daysExpended.toString() + " " + "days",
            ),
          ),
          PieChart(dataMap: dataMap),
        ],
      ),
    );
  }
}
