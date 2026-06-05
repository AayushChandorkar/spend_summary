import '../entities/spend_summary.dart';
import '../entities/transaction.dart';

abstract class SpendRepository {
  Future<SpendSummary> getSpendSummary();
  Future<void> addTransaction(Transaction t);
}
