import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

class TradingChart extends StatefulWidget {
  const TradingChart({super.key});

  @override
  State<TradingChart> createState() => _TradingChartState();
}

class _TradingChartState extends State<TradingChart> {
  // 1. Declare the tooltip behavior
  late TooltipBehavior _tooltipBehavior;

  @override
  void initState() {
    super.initState();
    // 2. Initialize with better configuration
    _tooltipBehavior = TooltipBehavior(
      enable: true,
      activationMode: ActivationMode.singleTap, // Try .longPress or .doubleTap
      color: Colors.blueGrey[800],
      borderColor: Colors.lightBlueAccent,
      borderWidth: 1,
      textStyle: const TextStyle(color: Colors.white, fontSize: 12),
      // 3. FIX: Use a builder for custom tooltip content
      builder: (dynamic data, dynamic point, dynamic series, int pointIndex, int seriesIndex) {
        final ChartData chartData = data as ChartData;
        return Container(
          padding: const EdgeInsets.all(8),
          child: Text(
            '${chartData.dateTime}\nPrice: \$${chartData.price.toStringAsFixed(2)}',
            style: const TextStyle(color: Colors.white),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 250,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        color: Colors.black,
      ),
      child: SfCartesianChart(
        plotAreaBackgroundColor: Colors.black,
        backgroundColor: Colors.black,
        // 4. Assign the tooltip behavior
        tooltipBehavior: _tooltipBehavior,
        primaryXAxis: CategoryAxis(
          labelStyle: const TextStyle(color: Colors.white),
          majorGridLines: const MajorGridLines(width: 0),
        ),
        primaryYAxis: NumericAxis(
          labelStyle: const TextStyle(color: Colors.white),
          axisLine: const AxisLine(width: 0),
          majorGridLines: const MajorGridLines(color: Colors.grey),
        ),
        series: <CartesianSeries>[
          LineSeries<ChartData, String>(
            // 5. IMPORTANT: Enable tooltip for this series
            enableTooltip: true,
            dataSource: _getData(),
            xValueMapper: (ChartData data, _) => data.dateTime,
            yValueMapper: (ChartData data, _) => data.price,
            color: Colors.lightBlueAccent,
            width: 2.5,
            markerSettings: const MarkerSettings(
              isVisible: true,
              color: Colors.white,
              shape: DataMarkerType.circle,
            ),
            // 6. Add a name for the series (appears in default tooltip)
            name: 'Price',
          ),
        ],
      ),
    );
  }

  List<ChartData> _getData() {
    return [
      ChartData("09:00", 100.0),
      ChartData("10:00", 115.5),
      ChartData("11:00", 68.25),
      ChartData("12:00", 115.0),
      ChartData("13:00", 128.75),
      ChartData("14:00", 122.3),
    ];
  }
}

class ChartData {
  final String dateTime;
  final double price;

  ChartData(this.dateTime, this.price);
}