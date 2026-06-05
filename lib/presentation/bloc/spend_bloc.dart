import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/transaction.dart';
import '../../domain/repositories/spend_repository.dart';
import '../../domain/usecases/get_spend_summary.dart';
import 'spend_event.dart';
import 'spend_state.dart';

const _categoryIcons = {
  'Food': Icons.restaurant,
  'Travel': Icons.flight,
  'Shopping': Icons.shopping_bag,
  'Entertainment': Icons.movie,
  'Health': Icons.local_hospital,
  'Utilities': Icons.bolt,
};

class SpendBloc extends Bloc<SpendEvent, SpendState> {
  final GetSpendSummary _usecase;
  final SpendRepository _repo;

  SpendBloc(this._usecase, this._repo) : super(SpendInitial()) {
    on<LoadSpendSummary>(_onLoad);
    on<AddTransaction>(_onAdd);
  }

  Future<void> _onLoad(LoadSpendSummary event, Emitter<SpendState> emit) async {
    emit(SpendLoading());
    try {
      emit(SpendLoaded(await _usecase()));
    } catch (e) {
      emit(SpendError(e.toString()));
    }
  }

  Future<void> _onAdd(AddTransaction event, Emitter<SpendState> emit) async {
    final t = Transaction(
      id: 'txn_${DateTime.now().millisecondsSinceEpoch}',
      title: event.title,
      amount: event.amount,
      category: event.category,
      date: event.date,
      iconCode: (_categoryIcons[event.category] ?? Icons.receipt).codePoint,
    );
    await _repo.addTransaction(t);
    emit(SpendLoaded(await _usecase()));
  }
}
