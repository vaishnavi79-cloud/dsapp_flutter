import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../api_service.dart';
import '../models.dart';

class PredictScreen extends StatefulWidget {
  const PredictScreen({super.key});
  @override
  State<PredictScreen> createState() => _PredictScreenState();
}

class _PredictScreenState extends State<PredictScreen> {
  final _itemController = TextEditingController();
  final _daysController = TextEditingController(text: '3');
  Map<String, dynamic>? _result;
  String? _error;
  bool _isLine = true;
  bool _loading = false;

  Future<void> _predict() async {
    final item = _itemController.text.trim();
    final days = int.tryParse(_daysController.text) ?? 1;
    if (item.isEmpty) {
      setState(() => _error = 'Enter item name');
      return;
    }
    setState(() { _error = null; _loading = true; _result = null; });
    try {
      final res = await ApiService.predict(item, days);
      setState(() => _result = res);
    } catch (e) {
      setState(() => _error = e.toString());
    } finally {
      setState(() => _loading = false);
    }
  }

  List<PredictionPoint> _pointsFromResult() {
    final list = (_result?['forecast'] ?? []) as List<dynamic>;
    return list
        .map((p) => PredictionPoint.fromJson(Map<String, dynamic>.from(p)))
        .toList();
  }


  Widget _chart() {
    final points = _pointsFromResult();
    if (points.isEmpty) return const SizedBox.shrink();

    final spots = List.generate(points.length, (i) => FlSpot(i.toDouble(), points[i].yhat.toDouble()));
    final labels = points.map((p) => p.ds).toList();

    if (_isLine) {
      return SizedBox(
        height: 260,
        child: LineChart(LineChartData(
          gridData: FlGridData(show: true),
          titlesData: FlTitlesData(
            leftTitles: AxisTitles(sideTitles: SideTitles(showTitles: true)),
            bottomTitles: AxisTitles(sideTitles: SideTitles(showTitles: true, getTitlesWidget: (v, meta) {
              final idx = v.toInt();
              if (idx < 0 || idx >= labels.length) return const SizedBox.shrink();
              return Text(labels[idx], style: const TextStyle(fontSize: 10));
            }, interval: 1)),
          ),
          lineBarsData: [LineChartBarData(spots: spots, isCurved: true, barWidth: 3, dotData: FlDotData(show: true))],
        )),
      );
    } else {
      return SizedBox(
        height: 260,
        child: BarChart(BarChartData(
          gridData: FlGridData(show: true),
          titlesData: FlTitlesData(
            leftTitles: AxisTitles(sideTitles: SideTitles(showTitles: true)),
            bottomTitles: AxisTitles(sideTitles: SideTitles(showTitles: true, getTitlesWidget: (v, meta) {
              final idx = v.toInt();
              if (idx < 0 || idx >= labels.length) return const SizedBox.shrink();
              return Text(labels[idx], style: const TextStyle(fontSize: 10));
            }, interval: 1)),
          ),
          barGroups: List.generate(spots.length, (i) => BarChartGroupData(x: i, barRods: [BarChartRodData(toY: spots[i].y)])),
        )),
      );
    }
  }

  @override
  void dispose() {
    _itemController.dispose();
    _daysController.dispose();
    super.dispose();
  }

  Widget _predList() {
    final pts = _pointsFromResult();
    if (pts.isEmpty) return Text(_result?['note'] ?? 'No prediction available');
    return Column(
      children: pts.map((p) {
        return Card(
          child: ListTile(
            title: Text(p.ds),
            trailing: Text(p.yhat.toString()),
            subtitle: const Text('Predicted consumption'),
          ),
        );
      }).toList(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Predict')),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(children: [
          Row(children: [
            Expanded(child: TextField(controller: _itemController, decoration: const InputDecoration(labelText: 'Item name'))),
            const SizedBox(width: 8),
            SizedBox(width: 100, child: TextField(controller: _daysController, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Days'))),
            const SizedBox(width: 8),
            ElevatedButton(onPressed: _loading ? null : _predict, child: _loading ? const SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white)) : const Text('Go')),
          ]),
          const SizedBox(height: 12),
          Row(mainAxisAlignment: MainAxisAlignment.end, children: [
            const Text('Chart: '),
            Switch(value: _isLine, onChanged: (v) => setState(() => _isLine = v)),
            const SizedBox(width: 6),
            Text(_isLine ? 'Line' : 'Bar'),
          ]),
          const SizedBox(height: 12),
          if (_error != null) Text(_error!, style: const TextStyle(color: Colors.red)),
          if (_result != null) Expanded(child: SingleChildScrollView(child: Column(children: [_chart(), const SizedBox(height: 12), _predList()]))) else Expanded(child: Center(child: Text(_loading ? 'Loading...' : 'Enter item & tap Go'))),
        ]),
      ),
    );
  }
}
