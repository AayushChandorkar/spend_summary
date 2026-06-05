import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../domain/entities/transaction.dart';

const _catColors = {
  'Food': Color(0xFFFF7043),
  'Travel': Color(0xFF42A5F5),
  'Shopping': Color(0xFFAB47BC),
  'Entertainment': Color(0xFF26C6DA),
  'Health': Color(0xFFEF5350),
  'Utilities': Color(0xFF78909C),
};

class TransactionList extends StatelessWidget {
  final List<Transaction> transactions;
  const TransactionList({super.key, required this.transactions});

  @override
  Widget build(BuildContext context) {
    return SliverList(
      delegate: SliverChildBuilderDelegate(
        (_, i) => _TransactionTile(t: transactions[i]),
        childCount: transactions.length,
      ),
    );
  }
}

class _TransactionTile extends StatelessWidget {
  final Transaction t;
  const _TransactionTile({required this.t});

  @override
  Widget build(BuildContext context) {
    final color = _catColors[t.category] ?? Colors.grey;
    final dateFmt = DateFormat('MMM d');
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: const Color(0xFF1A1A2E),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(
                IconData(t.iconCode, fontFamily: 'MaterialIcons'),
                color: color,
                size: 20,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    t.title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    '${t.category} · ${dateFmt.format(t.date)}',
                    style: const TextStyle(color: Colors.white38, fontSize: 12),
                  ),
                ],
              ),
            ),
            Text(
              '-₹${t.amount.toStringAsFixed(2)}',
              style: const TextStyle(
                color: Colors.white,
                fontSize: 14,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
