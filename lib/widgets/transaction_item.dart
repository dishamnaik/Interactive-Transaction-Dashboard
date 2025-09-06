import 'package:flutter/material.dart';
import '../models/transaction.dart';

class TransactionItem extends StatelessWidget {
  final Transaction transaction;

  const TransactionItem({super.key, required this.transaction});

  @override
  Widget build(BuildContext context) {
    Color statusColor;
    String statusEmoji;

    switch (transaction.status) {
      case 'Pending':
        statusColor = Colors.orange;
        statusEmoji = '⏳';
        break;
      case 'Completed':
        statusColor = Colors.green;
        statusEmoji = '✅';
        break;
      case 'Flagged for Review':
        statusColor = Colors.red;
        statusEmoji = '🚩';
        break;
      default:
        statusColor = Colors.grey;
        statusEmoji = '❓';
    }

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
      child: Material(
        elevation: 1,
        borderRadius: BorderRadius.circular(8.0),
        child: ListTile(
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 12.0,
            vertical: 8.0,
          ),
          title: Text(
            transaction.name,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
            overflow: TextOverflow.ellipsis,
          ),
          subtitle: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 4),
              Text(
                '\$${transaction.amount.toStringAsFixed(2)}',
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                ),
              ),
              Text(
                _formatDate(transaction.date),
                style: TextStyle(fontSize: 12, color: Colors.grey[600]),
              ),
            ],
          ),
          trailing: Container(
            padding: const EdgeInsets.all(6.0),
            decoration: BoxDecoration(
              color: statusColor.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Text(
              statusEmoji,
              style: TextStyle(fontSize: 16, color: statusColor),
            ),
          ),
        ),
      ),
    );
  }

  String _formatDate(DateTime date) {
    return '${date.month}/${date.day}/${date.year}';
  }
}
