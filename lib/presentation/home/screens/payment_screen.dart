import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../shared/widgets/primary_button.dart';

class PaymentScreen extends StatelessWidget {
  const PaymentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Payment')),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.grey.shade200),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.05),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                children: [
                   const Text(
                     'Total Amount',
                     style: TextStyle(color: Colors.grey),
                   ),
                   const SizedBox(height: 8),
                   Text(
                     '\$25.00',
                     style: TextStyle(
                       fontSize: 32,
                       fontWeight: FontWeight.bold,
                       color: Theme.of(context).primaryColor,
                     ),
                   ),
                   const Padding(
                     padding: EdgeInsets.symmetric(vertical: 24),
                     child: Divider(),
                   ),
                   Row(
                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
                     children: const [
                       Text('Consultation Fee', style: TextStyle(fontWeight: FontWeight.w500)),
                       Text('\$25.00', style: TextStyle(fontWeight: FontWeight.bold)),
                     ],
                   ),
                ],
              ),
            ),
            const SizedBox(height: 32),
            const Text('Payment Method', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            const SizedBox(height: 16),
            _PaymentOption(icon: Icons.credit_card, title: 'Credit / Debit Card', isSelected: true),
            const SizedBox(height: 12),
            _PaymentOption(icon: Icons.account_balance_wallet, title: 'UPI / Wallets', isSelected: false),
            
            const Spacer(),
            PrimaryButton(
              text: 'Pay Now',
              onPressed: () {
                // Mock Payment Success
                showDialog(
                  context: context,
                  barrierDismissible: false,
                  builder: (context) => AlertDialog(
                    content: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.check_circle, color: Colors.green, size: 64),
                        const SizedBox(height: 16),
                        const Text(
                          'Payment Successful!',
                          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 8),
                        const Text('Redirecting to queue...'),
                      ],
                    ),
                  ),
                );
                
                Future.delayed(const Duration(seconds: 2), () {
                  context.pop(); // Close dialog
                  context.go('/queue');
                });
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _PaymentOption extends StatelessWidget {
  final IconData icon;
  final String title;
  final bool isSelected;

  const _PaymentOption({
    required this.icon,
    required this.title,
    required this.isSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      decoration: BoxDecoration(
        color: isSelected ? Theme.of(context).primaryColor.withOpacity(0.05) : Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isSelected ? Theme.of(context).primaryColor : Colors.grey.shade300,
        ),
      ),
      child: Row(
        children: [
          Icon(icon, color: isSelected ? Theme.of(context).primaryColor : Colors.grey),
          const SizedBox(width: 16),
          Text(
            title,
            style: TextStyle(
              fontWeight: FontWeight.w600,
              color: isSelected ? Theme.of(context).primaryColor : Colors.black87,
            ),
          ),
          const Spacer(),
          if (isSelected)
            Icon(Icons.check_circle, color: Theme.of(context).primaryColor),
        ],
      ),
    );
  }
}
