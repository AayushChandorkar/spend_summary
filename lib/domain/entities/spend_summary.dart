import 'package:equatable/equatable.dart';
import 'category_spend.dart';
import 'transaction.dart';

class SpendSummary extends Equatable {
  final double totalSpend;
  final double lastMonthSpend;
  final List<CategorySpend> categories;
  final List<Transaction> transactions;

  const SpendSummary({
    required this.totalSpend,
    required this.lastMonthSpend,
    required this.categories,
    required this.transactions,
  });

  double get percentChange =>
      lastMonthSpend == 0 ? 0 : ((totalSpend - lastMonthSpend) / lastMonthSpend) * 100;

  @override
  List<Object?> get props => [totalSpend, lastMonthSpend];
}
