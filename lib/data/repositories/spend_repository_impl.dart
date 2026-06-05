import 'package:flutter/material.dart';
import '../../domain/entities/category_spend.dart';
import '../../domain/entities/spend_summary.dart';
import '../../domain/entities/transaction.dart';
import '../../domain/repositories/spend_repository.dart';
import '../datasources/spend_local_datasource.dart';
import '../models/transaction_model.dart';

const _categoryMeta = {
  'Food': (0xFFFF7043, Icons.restaurant),
  'Travel': (0xFF42A5F5, Icons.flight),
  'Shopping': (0xFFAB47BC, Icons.shopping_bag),
  'Entertainment': (0xFF26C6DA, Icons.movie),
  'Health': (0xFFEF5350, Icons.local_hospital),
  'Utilities': (0xFF78909C, Icons.bolt),
};

class SpendRepositoryImpl implements SpendRepository {
  final SpendLocalDatasource _ds;
  const SpendRepositoryImpl(this._ds);

  @override
  Future<void> addTransaction(Transaction t) =>
      _ds.saveTransaction(TransactionModel.fromEntity(t));

  @override
  Future<SpendSummary> getSpendSummary() async {
    final all = await _ds.getAllTransactions();
    final transactions = all.take(57).toList();

    final totals = <String, double>{};
    for (final t in all) {
      totals[t.category] = (totals[t.category] ?? 0) + t.amount;
    }

    final categories = totals.entries.map((e) {
      final meta = _categoryMeta[e.key]!;
      return CategorySpend(
        name: e.key,
        amount: e.value,
        iconCode: meta.$2.codePoint,
        color: Color(meta.$1),
      );
    }).toList()
      ..sort((a, b) => b.amount.compareTo(a.amount));

    final total = totals.values.fold(0.0, (s, v) => s + v);
    const lastMonth = 3200.0;

    return SpendSummary(
      totalSpend: total,
      lastMonthSpend: lastMonth,
      categories: categories,
      transactions: transactions,
    );
  }
}
