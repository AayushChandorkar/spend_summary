import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

class CategorySpend extends Equatable {
  final String name;
  final double amount;
  final int iconCode;
  final Color color;

  const CategorySpend({
    required this.name,
    required this.amount,
    required this.iconCode,
    required this.color,
  });

  @override
  List<Object?> get props => [name];
}
