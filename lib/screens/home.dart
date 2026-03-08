import 'package:flutter/material.dart';
import 'add_entry.dart';
import 'history.dart';
import 'wastage_summary.dart';
import 'predict.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(colors: [Color(0xFFe0f2f1), Color(0xFF80cbc4)], begin: Alignment.topLeft, end: Alignment.bottomRight),
          ),
          child: Column(
            children: [
              const SizedBox(height: 24),
              Hero(
                tag: 'title',
                child: Material(
                  color: Colors.transparent,
                  child: Text('Canteen Demand', style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold)),
                ),
              ),
              const SizedBox(height: 8),
              Text('Predict & reduce wastage', style: Theme.of(context).textTheme.bodyLarge),
              const SizedBox(height: 32),
              Expanded(
                child: GridView.count(
                  padding: const EdgeInsets.all(20),
                  crossAxisCount: 2,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  children: [
                    _Tile(icon: Icons.add, label: 'Add Entry', color: Colors.teal.shade700, onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const AddEntryScreen()))),
                    _Tile(icon: Icons.history, label: 'History', color: Colors.deepPurple.shade400, onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const HistoryScreen()))),
                    _Tile(icon: Icons.pie_chart, label: 'Wastage', color: Colors.orange.shade600, onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const WastageSummaryScreen()))),
                    _Tile(icon: Icons.analytics, label: 'Predict', color: Colors.indigo.shade600, onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const PredictScreen()))),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Tile extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;
  const _Tile({required this.icon, required this.label, required this.color, required this.onTap});
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Ink(
        decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(16), boxShadow: [BoxShadow(color: color.withOpacity(0.3), blurRadius: 8, offset: const Offset(0,4))]),
        child: Center(
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            Icon(icon, size: 44, color: Colors.white),
            const SizedBox(height: 12),
            Text(label, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600)),
          ]),
        ),
      ),
    );
  }
}
