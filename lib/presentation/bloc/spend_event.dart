import 'package:equatable/equatable.dart';

abstract class SpendEvent extends Equatable {
  const SpendEvent();
  @override
  List<Object?> get props => [];
}

class LoadSpendSummary extends SpendEvent {
  const LoadSpendSummary();
}

class AddTransaction extends SpendEvent {
  final String title;
  final String category;
  final double amount;
  final DateTime date;

  const AddTransaction({
    required this.title,
    required this.category,
    required this.amount,
    required this.date,
  });

  @override
  List<Object?> get props => [title, category, amount, date];
}
