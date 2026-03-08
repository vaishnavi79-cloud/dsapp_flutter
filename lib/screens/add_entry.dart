import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models.dart';
import '../api_service.dart';

class AddEntryScreen extends StatefulWidget {
  const AddEntryScreen({super.key});
  @override
  State<AddEntryScreen> createState() => _AddEntryScreenState();
}

class _AddEntryScreenState extends State<AddEntryScreen> {
  final _formKey = GlobalKey<FormState>();
  final _itemController = TextEditingController();
  final _preparedController = TextEditingController();
  final _consumedController = TextEditingController();
  DateTime selectedDate = DateTime.now();
  bool _loading = false;

  @override
  void dispose() {
    _itemController.dispose();
    _preparedController.dispose();
    _consumedController.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final dt = await showDatePicker(context: context, initialDate: selectedDate, firstDate: DateTime(2020), lastDate: DateTime(2100));
    if (dt != null) setState(() => selectedDate = dt);
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _loading = true);
    final entry = FoodEntryCreate(
      date: DateFormat('yyyy-MM-dd').format(selectedDate),
      itemName: _itemController.text.trim(),
      preparedQty: num.parse(_preparedController.text),
      consumedQty: num.parse(_consumedController.text),
    );
    try {
      final res = await ApiService.addEntry(entry);
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Saved id=${res.id}'), backgroundColor: Colors.green));
      _itemController.clear();
      _preparedController.clear();
      _consumedController.clear();
    } catch (e) {
      showDialog(context: context, builder: (_) => AlertDialog(title: const Text('Error'), content: Text(e.toString()), actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text('OK'))]));
    } finally {
      setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add Entry')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(children: [
            TextFormField(
              controller: _itemController,
              decoration: const InputDecoration(labelText: 'Item name', border: OutlineInputBorder()),
              validator: (v) => (v == null || v.trim().isEmpty) ? 'Required' : null,
            ),
            const SizedBox(height: 12),
            Row(children: [
              Expanded(child: TextFormField(controller: _preparedController, decoration: const InputDecoration(labelText: 'Prepared qty', border: OutlineInputBorder()), keyboardType: TextInputType.number, validator: (v) => (v == null || num.tryParse(v) == null) ? 'Number required' : null)),
              const SizedBox(width: 10),
              Expanded(child: TextFormField(controller: _consumedController, decoration: const InputDecoration(labelText: 'Consumed qty', border: OutlineInputBorder()), keyboardType: TextInputType.number, validator: (v) => (v == null || num.tryParse(v) == null) ? 'Number required' : null)),
            ]),
            const SizedBox(height: 12),
            Row(children: [
              Text('Date: ${DateFormat('yyyy-MM-dd').format(selectedDate)}'),
              const SizedBox(width: 12),
              ElevatedButton(onPressed: _pickDate, child: const Text('Pick')),
            ]),
            const SizedBox(height: 20),
            SizedBox(height: 48, child: ElevatedButton(onPressed: _loading ? null : _submit, child: _loading ? const CircularProgressIndicator(color: Colors.white) : const Text('Save'))),
          ]),
        ),
      ),
    );
  }
}
