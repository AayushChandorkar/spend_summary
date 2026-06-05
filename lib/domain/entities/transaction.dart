import 'package:equatable/equatable.dart';

class Transaction extends Equatable {
  final String id;
  final String title;
  final double amount;
  final String category;
  final DateTime date;
  final int iconCode;

  const Transaction({
    required this.id,
    required this.title,
    required this.amount,
    required this.category,
    required this.date,
    required this.iconCode,
  });

  @override
  List<Object?> get props => [id];
}
