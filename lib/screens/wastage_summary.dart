import 'package:flutter/material.dart';
import '../api_service.dart';

class WastageSummaryScreen extends StatefulWidget {
  const WastageSummaryScreen({super.key});
  @override
  State<WastageSummaryScreen> createState() => _WastageSummaryScreenState();
}

class _WastageSummaryScreenState extends State<WastageSummaryScreen> {
  Future<Map<String, dynamic>>? _future;

  @override
  void initState() {
    super.initState();
    _future = ApiService.wastageSummary();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Wastage Summary')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: FutureBuilder<Map<String, dynamic>>(
          future: _future,
          builder: (context, snap) {
            if (snap.connectionState == ConnectionState.waiting) return const Center(child: CircularProgressIndicator());
            if (snap.hasError) return Center(child: Text('Error: ${snap.error}'));
            final map = snap.data ?? {};
            if (map.containsKey('message')) {
              return Center(child: Text(map['message']));
            }
            final total = map['total_wastage']?.toString() ?? '0';
            final byItem = Map<String, dynamic>.from(map['by_item'] ?? {});
            return Column(children: [
              Card(
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                child: ListTile(
                  title: const Text('Total Wastage'),
                  trailing: Text(total, style: const TextStyle(fontWeight: FontWeight.bold)),
                ),
              ),
              const SizedBox(height: 12),
              const Align(alignment: Alignment.centerLeft, child: Text('By item', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600))),
              const SizedBox(height: 8),
              Expanded(child: ListView(children: byItem.entries.map((e) => ListTile(title: Text(e.key), trailing: Text('${e.value}'))).toList()))
            ]);
          },
        ),
      ),
    );
  }
}
