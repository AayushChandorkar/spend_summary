import 'package:equatable/equatable.dart';
import '../../domain/entities/spend_summary.dart';

abstract class SpendState extends Equatable {
  const SpendState();
  @override
  List<Object?> get props => [];
}

class SpendInitial extends SpendState {}

class SpendLoading extends SpendState {}

class SpendLoaded extends SpendState {
  final SpendSummary summary;
  const SpendLoaded(this.summary);
  @override
  List<Object?> get props => [summary];
}

class SpendError extends SpendState {
  final String message;
  const SpendError(this.message);
  @override
  List<Object?> get props => [message];
}
