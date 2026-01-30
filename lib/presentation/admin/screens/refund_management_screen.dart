import 'package:flutter/material.dart';

class RefundManagementScreen extends StatelessWidget {
  const RefundManagementScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Refund Requests')),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: 4,
        itemBuilder: (context, index) {
          final isPending = index == 0;
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: isPending ? Colors.orange.withOpacity(0.1) : Colors.green.withOpacity(0.1),
                child: Icon(
                  isPending ? Icons.access_time : Icons.check,
                  color: isPending ? Colors.orange : Colors.green,
                ),
              ),
              title: Text('Booking #${1023 + index}'),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('User Cancelled • \$25.00'),
                  Text(
                    isPending ? 'Action Required' : 'Processed on Oct 20',
                    style: TextStyle(
                      color: isPending ? Colors.red : Colors.grey,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
              trailing: isPending 
                ? ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                    ),
                    child: const Text('Process'),
                  )
                : null,
            ),
          );
        },
      ),
    );
  }
}
