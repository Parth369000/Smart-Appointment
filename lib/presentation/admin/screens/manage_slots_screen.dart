import 'package:flutter/material.dart';
import '../../shared/widgets/primary_button.dart';

class ManageSlotsScreen extends StatefulWidget {
  const ManageSlotsScreen({super.key});

  @override
  State<ManageSlotsScreen> createState() => _ManageSlotsScreenState();
}

class _ManageSlotsScreenState extends State<ManageSlotsScreen> {
  bool _isWeekendOff = true;
  TimeOfDay _startTime = const TimeOfDay(hour: 9, minute: 0);
  TimeOfDay _endTime = const TimeOfDay(hour: 17, minute: 0);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Manage Slots')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Slot Configuration',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text(
              'Define working hours to auto-generate slots.',
              style: TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 24),
            
            // Time Pickers
            ListTile(
              title: const Text('Opening Time'),
              trailing: Text(_startTime.format(context), style: const TextStyle(fontWeight: FontWeight.bold)),
              onTap: () async {
                final time = await showTimePicker(context: context, initialTime: _startTime);
                if (time != null) setState(() => _startTime = time);
              },
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12), side: BorderSide(color: Colors.grey.shade300)),
            ),
            const SizedBox(height: 12),
            ListTile(
              title: const Text('Closing Time'),
              trailing: Text(_endTime.format(context), style: const TextStyle(fontWeight: FontWeight.bold)),
              onTap: () async {
                final time = await showTimePicker(context: context, initialTime: _endTime);
                if (time != null) setState(() => _endTime = time);
              },
               shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12), side: BorderSide(color: Colors.grey.shade300)),
            ),
            
            const SizedBox(height: 24),
            SwitchListTile(
              title: const Text('Mark Weekends as Off'),
              value: _isWeekendOff,
              onChanged: (val) => setState(() => _isWeekendOff = val),
              contentPadding: EdgeInsets.zero,
            ),
            
            const SizedBox(height: 32),
            PrimaryButton(
              text: 'Save & Generate Slots',
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Slots Generated Successfully')),
                );
              },
            ),
            
            const SizedBox(height: 48),
            const Text(
              'Block Specific Slots',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            // Mock blocked slot list
             Card(
              child: ListTile(
                title: const Text('Oct 15, 2026 - 10:00 AM'),
                subtitle: const Text('Blocked (Personal Emergency)'),
                trailing: IconButton(
                  icon: const Icon(Icons.delete_outline, color: Colors.red),
                  onPressed: () {},
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
