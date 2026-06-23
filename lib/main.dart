import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '高性能柱状图',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),

      home: const BarChartPage(),
    );
  }
}

class BarChartPage extends StatelessWidget {
  const BarChartPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF23282E),
      appBar: AppBar(title: const Text('高性能柱状图')),
      body: const Padding(
        padding: EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Column(
            children: [
              ///金额
              Text("金额", style: TextStyle(color: Colors.white)),
              HighPerformanceBarChart(),
              SizedBox(height: 10),

              ///功率
              Text("功率", style: TextStyle(color: Colors.white)),
              HighPerformanceBarChart2(),
              SizedBox(height: 10),
            ],
          ),
        ),
      ),
    );
  }
}

///金额
class HighPerformanceBarChart extends StatefulWidget {
  const HighPerformanceBarChart({super.key});

  @override
  State<HighPerformanceBarChart> createState() =>
      _HighPerformanceBarChartState();
}

class _HighPerformanceBarChartState extends State<HighPerformanceBarChart> {
  late List<ChartData> _chartData;

  @override
  void initState() {
    super.initState();
    _chartData = _loadChartData();
  }

  List<ChartData> _loadChartData() {
    final rawData = [
      {'dateTime': '2026-03-01', 'summaryValue': 746.61},
      {'dateTime': '2026-03-02', 'summaryValue': 746.66},
      {'dateTime': '2026-03-03', 'summaryValue': 710.4},
      {'dateTime': '2026-03-04', 'summaryValue': 725.9},
      {'dateTime': '2026-03-05', 'summaryValue': 747.8},
      {'dateTime': '2026-03-06', 'summaryValue': 724.6},
      {'dateTime': '2026-03-07', 'summaryValue': 739.4},
      {'dateTime': '2026-03-08', 'summaryValue': 298.0},
      {'dateTime': '2026-03-09', 'summaryValue': 746.6},
      {'dateTime': '2026-03-10', 'summaryValue': 710.4},
      {'dateTime': '2026-03-11', 'summaryValue': 725.9},
      {'dateTime': '2026-03-12', 'summaryValue': 747.8},
      {'dateTime': '2026-03-13', 'summaryValue': 724.6},
      {'dateTime': '2026-03-14', 'summaryValue': 739.4},
      {'dateTime': '2026-03-15', 'summaryValue': 1298.0},
      {'dateTime': '2026-03-16', 'summaryValue': 746.6},
      {'dateTime': '2026-03-17', 'summaryValue': 746.6},
      {'dateTime': '2026-03-18', 'summaryValue': 710.4},
      {'dateTime': '2026-03-19', 'summaryValue': 725.9},
      {'dateTime': '2026-03-20', 'summaryValue': 1747.8},
      {'dateTime': '2026-03-21', 'summaryValue': 724.6},
      {'dateTime': '2026-03-22', 'summaryValue': 739.4},
      {'dateTime': '2026-03-23', 'summaryValue': 298.0},
      {'dateTime': '2026-03-24', 'summaryValue': 746.6},
      {'dateTime': '2026-03-25', 'summaryValue': 710.4},
      {'dateTime': '2026-03-26', 'summaryValue': 725.9},
      {'dateTime': '2026-03-27', 'summaryValue': 747.8},
      {'dateTime': '2026-03-28', 'summaryValue': 724.6},
      {'dateTime': '2026-03-29', 'summaryValue': 739.4},
      {'dateTime': '2026-03-30', 'summaryValue': 298.0},
      {'dateTime': '2026-03-31', 'summaryValue': 298.0},
    ];
    return rawData.map((item) {
      return ChartData(
        item['dateTime'].toString(),
        double.tryParse(item['summaryValue'].toString()) ?? 0,
      );
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 300,
      width: double.maxFinite,
      child: SfCartesianChart(
        plotAreaBorderWidth: 0,
        margin: const EdgeInsets.all(5),
        zoomPanBehavior: ZoomPanBehavior(
          enablePinching: true,
          enablePanning: true,
          enableDoubleTapZooming: false,
          zoomMode: ZoomMode.x,
          enableSelectionZooming: true,
        ),
        tooltipBehavior: TooltipBehavior(
          enable: true,
          activationMode: ActivationMode.singleTap,
          textStyle: TextStyle(fontSize: 8),
          //format: 'point.x\npoint.y',
          /*builder: (dynamic data, dynamic point, dynamic series,int pointIndex, int seriesIndex) {
            return Column(
              mainAxisSize : MainAxisSize.min,
              children: [
              //Text("${_chartData[pointIndex].x}",style: TextStyle(color: Colors.white),),
              Text("${_chartData[pointIndex].y}",style: TextStyle(color: Colors.white),)
            ],);
          }*/
          builder:
              (
                dynamic data,
                dynamic point,
                dynamic series,
                int pointIndex,
                int seriesIndex,
              ) {
                String symbol = NumberFormat.simpleCurrency(
                  locale: Localizations.localeOf(context).toString(),
                ).currencySymbol;
                double y = _chartData[pointIndex].y;
                String x = _chartData[pointIndex].x;
                String value = NumberFormat(
                  '0.00',
                ).format((y * 100).truncateToDouble() / 100);
                return Container(
                  margin: EdgeInsetsDirectional.all(5),
                  child: Text.rich(
                    TextSpan(
                      text: "$x",
                      style: TextStyle(color: Colors.white, fontSize: 8),
                      children: [
                        TextSpan(text: "\n"),
                        TextSpan(
                          text: "$symbol$value",
                          style: TextStyle(
                            color: Color(0xFF0978E9),
                            fontSize: 10,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
        ),
        primaryXAxis: DateTimeAxis(
          dateFormat: DateFormat('yyyy-MM-dd'),
          labelRotation: 0,
          labelStyle: const TextStyle(fontSize: 8, color: Color(0xA8FFFFFF)),
          autoScrollingMode: AutoScrollingMode.start,
          intervalType: DateTimeIntervalType.days,
          enableAutoIntervalOnZooming: true,
          majorGridLines: MajorGridLines(width: 0, color: Colors.transparent),
        ),
        primaryYAxis: NumericAxis(
          //labelFormat: '{value}',
          ///货币
          numberFormat: NumberFormat.compactSimpleCurrency(
            locale: Localizations.localeOf(context).toString(),
          ),
          majorGridLines: MajorGridLines(
            color: Color(0xA8FFFFFF),
            dashArray: <double>[7, 7],
            width: 0.5,
          ),
          labelStyle: TextStyle(color: Color(0xA8FFFFFF), fontSize: 9),
        ),
        series: <CartesianSeries<ChartData, DateTime>>[
          ColumnSeries<ChartData, DateTime>(
            name: "",
            dataSource: _chartData.where((d) => d.y >= 0).toList(),
            xValueMapper: (ChartData data, _) => DateTime.parse(data.x),
            yValueMapper: (ChartData data, _) => data.y,
            width: 0.4,
            spacing: 0.1,
            dataLabelSettings: const DataLabelSettings(isVisible: false),
            animationDuration: 0,
            enableTooltip: true,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(4)),
            gradient: const LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Color(0xFF43FFFF), Color(0xFF0978E9)],
            ),
          ),
          ColumnSeries<ChartData, DateTime>(
            name: "",
            dataSource: _chartData.where((d) => d.y < 0).toList(),
            xValueMapper: (ChartData data, _) => DateTime.parse(data.x),
            yValueMapper: (ChartData data, _) => data.y,
            width: 0.4,
            spacing: 0.1,
            dataLabelSettings: const DataLabelSettings(isVisible: false),
            //animationDuration: 0,
            enableTooltip: true,
            borderRadius: const BorderRadius.vertical(
              bottom: Radius.circular(4),
            ),
            gradient: const LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Color(0xFF0978E9), Color(0xFF43FFFF)],
            ),
          ),
        ],
      ),
    );
  }
}

class ChartData {
  ChartData(this.x, this.y);
  final String x;
  final double y;
}

///功率
class HighPerformanceBarChart2 extends StatefulWidget {
  const HighPerformanceBarChart2({super.key});

  @override
  State<HighPerformanceBarChart2> createState() =>
      _HighPerformanceBarChartState2();
}

class _HighPerformanceBarChartState2 extends State<HighPerformanceBarChart2> {
  late List<ChartData> _chartData;

  @override
  void initState() {
    super.initState();
    _chartData = _loadChartData();
  }

  List<ChartData> _loadChartData() {
    final rawData = [
      {'dateTime': '2026-03-01', 'summaryValue': 746.6191},
      {'dateTime': '2026-03-02', 'summaryValue': 746.60},
      {'dateTime': '2026-03-03', 'summaryValue': 710.41},
      {'dateTime': '2026-03-04', 'summaryValue': 725.92},
      {'dateTime': '2026-03-05', 'summaryValue': 747.86},
      {'dateTime': '2026-03-06', 'summaryValue': 724.65},
      {'dateTime': '2026-03-07', 'summaryValue': 739.4},
      {'dateTime': '2026-03-08', 'summaryValue': 298.0},
      {'dateTime': '2026-03-09', 'summaryValue': 746.6},
      {'dateTime': '2026-03-10', 'summaryValue': 710.4},
      {'dateTime': '2026-03-11', 'summaryValue': 725.9},
      {'dateTime': '2026-03-12', 'summaryValue': 747.8},
      {'dateTime': '2026-03-13', 'summaryValue': 724.6},
      {'dateTime': '2026-03-14', 'summaryValue': 739.4},
      {'dateTime': '2026-03-15', 'summaryValue': 1298.0},
      {'dateTime': '2026-03-16', 'summaryValue': 746.6},
      {'dateTime': '2026-03-17', 'summaryValue': 746.6},
      {'dateTime': '2026-03-18', 'summaryValue': 710.4},
      {'dateTime': '2026-03-19', 'summaryValue': 725.9},
      {'dateTime': '2026-03-20', 'summaryValue': 1747.8},
      {'dateTime': '2026-03-21', 'summaryValue': 724.6},
      {'dateTime': '2026-03-22', 'summaryValue': 739.4},
      {'dateTime': '2026-03-23', 'summaryValue': 298.0},
      {'dateTime': '2026-03-24', 'summaryValue': 746.6},
      {'dateTime': '2026-03-25', 'summaryValue': 710.4},
      {'dateTime': '2026-03-26', 'summaryValue': 725.9},
      {'dateTime': '2026-03-27', 'summaryValue': 747.8},
      {'dateTime': '2026-03-28', 'summaryValue': 724.6},
      {'dateTime': '2026-03-29', 'summaryValue': 739.4},
      {'dateTime': '2026-03-30', 'summaryValue': 298.0},
      {'dateTime': '2026-03-31', 'summaryValue': 298.0},
    ];
    return rawData.map((item) {
      return ChartData(
        item['dateTime'].toString(),
        double.tryParse(item['summaryValue'].toString()) ?? 0,
      );
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 300,
      width: double.maxFinite,
      child: SfCartesianChart(
        plotAreaBorderWidth: 0,
        margin: const EdgeInsets.all(5),
        /*trackballBehavior: TrackballBehavior(
          enable: true,
          activationMode: ActivationMode.singleTap,
          tooltipDisplayMode:
          TrackballDisplayMode.groupAllPoints,
        ),*/
        zoomPanBehavior: ZoomPanBehavior(
          enablePinching: true,
          enablePanning: true,
          enableDoubleTapZooming: false,
          zoomMode: ZoomMode.x,
          enableSelectionZooming: true,
        ),
        tooltipBehavior: TooltipBehavior(
          enable: true,
          activationMode: ActivationMode.singleTap,
          textStyle: TextStyle(fontSize: 8),
          //decimalPlaces: 1,
          //format: 'point.x\npoint.y KW',
          builder:
              (
                dynamic data,
                dynamic point,
                dynamic series,
                int pointIndex,
                int seriesIndex,
              ) {
                String x = _chartData[pointIndex].x;
                double y = _chartData[pointIndex].y;
                String value = NumberFormat(
                  '0.00',
                ).format((y * 100).truncateToDouble() / 100);
                return Container(
                  margin: EdgeInsetsDirectional.all(5),
                  child: Text.rich(
                    TextSpan(
                      text: x,
                      style: TextStyle(color: Colors.white, fontSize: 8),
                      children: [
                        TextSpan(text: "\n"),
                        TextSpan(
                          text: "$value KW",
                          style: TextStyle(
                            color: Color(0xFFFFA600),
                            fontSize: 10,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
        ),
        primaryXAxis: DateTimeAxis(
          dateFormat: DateFormat('yyyy-MM-dd'),
          labelRotation: 0,
          labelStyle: const TextStyle(fontSize: 8, color: Color(0xA8FFFFFF)),
          autoScrollingMode: AutoScrollingMode.start,
          intervalType: DateTimeIntervalType.days,
          enableAutoIntervalOnZooming: true,
          // autoScrollingDelta: 6,
          // interval: null,
          // minimum: DateTime(2026, 3, 2),
          // maximum: DateTime(2026, 3, 3),
          //plotOffset: 0,
          majorGridLines: MajorGridLines(width: 0, color: Colors.transparent),
        ),
        primaryYAxis: NumericAxis(
          labelFormat: '{value}',
          //minimum:0.0,
          //maximum: ,
          //decimalPlaces:1,
          ///普通数值 (会导致y轴的值四舍五入，没有小数点)
          numberFormat: NumberFormat.compact(),

          ///货币
          /* numberFormat: NumberFormat.compactSimpleCurrency(
              locale: Localizations.localeOf(context).toString(),
            ),*/
          majorGridLines: MajorGridLines(
            color: Color(0xA8FFFFFF),
            dashArray: <double>[7, 7],
            width: 0.5,
          ),
          labelStyle: TextStyle(color: Color(0xA8FFFFFF), fontSize: 10),
        ),
        series: <CartesianSeries<ChartData, DateTime>>[
          ColumnSeries<ChartData, DateTime>(
            name: "",
            dataSource: _chartData.where((d) => d.y >= 0.0).toList(),
            xValueMapper: (ChartData data, _) => DateTime.parse(data.x),
            yValueMapper: (ChartData data, _) => data.y,
            width: 0.4,
            spacing: 0.1,
            dataLabelSettings: DataLabelSettings(isVisible: false),
            animationDuration: 0,
            enableTooltip: true,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(4)),
            gradient: const LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Color(0xFFFEDB65), Color(0xFFFFA600)],
            ),
          ),
          ColumnSeries<ChartData, DateTime>(
            name: "",
            dataSource: _chartData.where((d) => d.y < 0.0).toList(),
            xValueMapper: (ChartData data, _) => DateTime.parse(data.x),
            yValueMapper: (ChartData data, _) => data.y,
            width: 0.4,
            spacing: 0.1,
            dataLabelSettings: const DataLabelSettings(isVisible: false),
            animationDuration: 0,
            enableTooltip: true,
            borderRadius: const BorderRadius.vertical(
              bottom: Radius.circular(4),
            ),

            /*gradient: const LinearGradient(
              begin: Alignment.bottomCenter,
              end: Alignment.topCenter,
              colors: [Colors.redAccent, Colors.red],
            ),*/
            gradient: const LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Color(0xFFFFA600), Color(0xFFFEDB65)],
            ),
          ),
        ],
      ),
    );
  }
}
