import 'package:flutter/material.dart';
import '../models.dart';
import '../api_service.dart';

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key});
  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  final _controller = TextEditingController();
  Future<List<FoodEntryOut>>? _future;

  @override
  void initState() {
    super.initState();
    _future = ApiService.history();
  }

  void _search() {
    setState(() => _future = ApiService.history(itemName: _controller.text.trim().isEmpty ? null : _controller.text.trim()));
  }

  Widget _tile(FoodEntryOut f) {
    return Card(
      elevation: 3,
      margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 6),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        title: Text('${f.itemName} • ${f.date}'),
        subtitle: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('Prepared: ${f.preparedQty}, Consumed: ${f.consumedQty}'),
          const SizedBox(height: 4),
          Text('Wastage: ${f.wastage}', style: const TextStyle(color: Colors.redAccent)),
        ]),
        trailing: Text('#${f.id}'),
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('History')),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(children: [
          Row(children: [
            Expanded(child: TextField(controller: _controller, decoration: const InputDecoration(prefixIcon: Icon(Icons.search), hintText: 'Item name', border: OutlineInputBorder()))),
            const SizedBox(width: 8),
            ElevatedButton(onPressed: _search, child: const Text('Search'))
          ]),
          const SizedBox(height: 12),
          Expanded(
            child: FutureBuilder<List<FoodEntryOut>>(
              future: _future,
              builder: (context, snap) {
                if (snap.connectionState == ConnectionState.waiting) return const Center(child: CircularProgressIndicator());
                if (snap.hasError) return Center(child: Text('Error: ${snap.error}'));
                final data = snap.data ?? [];
                if (data.isEmpty) return const Center(child: Text('No records'));
                return ListView.builder(itemCount: data.length, itemBuilder: (_, i) => _tile(data[i]));
              },
            ),
          )
        ]),
      ),
    );
  }
}
