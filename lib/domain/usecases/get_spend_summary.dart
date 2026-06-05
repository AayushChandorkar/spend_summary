import '../entities/spend_summary.dart';
import '../repositories/spend_repository.dart';

class GetSpendSummary {
  final SpendRepository _repo;
  const GetSpendSummary(this._repo);

  Future<SpendSummary> call() => _repo.getSpendSummary();
}
