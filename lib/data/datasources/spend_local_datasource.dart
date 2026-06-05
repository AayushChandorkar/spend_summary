import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import '../models/transaction_model.dart';

const _boxName = 'transactions';
const _seededKey = 'seeded';

class SpendLocalDatasource {
  Future<Box> _openBox() => Hive.openBox(_boxName);

  Future<void> saveTransaction(TransactionModel t) async {
    final box = await _openBox();
    await box.put(t.id, t.toMap());
  }

  Future<List<TransactionModel>> getTransactions() async {
    final box = await _openBox();
    if (box.get(_seededKey) == null) await _seed(box);
    final all = _sorted(box);
    return all.take(57).toList();
  }

  Future<List<TransactionModel>> getAllTransactions() async {
    final box = await _openBox();
    if (box.get(_seededKey) == null) await _seed(box);
    return _sorted(box);
  }

  List<TransactionModel> _sorted(Box box) =>
      (box.keys
              .where((k) => k != _seededKey)
              .map((k) => TransactionModel.fromMap(box.get(k) as Map))
              .toList())
          ..sort((a, b) => b.date.compareTo(a.date));

  Future<void> _seed(Box box) async {
    final now = DateTime.now();
    final data = _mockTransactions(now);
    for (final t in data) {
      await box.put(t.id, t.toMap());
    }
    await box.put(_seededKey, true);
  }

  static List<TransactionModel> _mockTransactions(DateTime now) {
    final entries = [
      ('Uber Eats', 'Food', 34.50, Icons.restaurant.codePoint, 0),
      ('Emirates Flight', 'Travel', 520.00, Icons.flight.codePoint, 1),
      ('Amazon', 'Shopping', 89.99, Icons.shopping_bag.codePoint, 2),
      ('Netflix', 'Entertainment', 15.99, Icons.movie.codePoint, 3),
      ('Pharmacy', 'Health', 42.00, Icons.local_hospital.codePoint, 4),
      ('Electricity Bill', 'Utilities', 68.00, Icons.bolt.codePoint, 5),
      ('Zomato', 'Food', 22.75, Icons.restaurant.codePoint, 6),
      ('Hotel Booking', 'Travel', 210.00, Icons.flight.codePoint, 7),
      ('Nike Store', 'Shopping', 130.00, Icons.shopping_bag.codePoint, 8),
      ('Spotify', 'Entertainment', 9.99, Icons.movie.codePoint, 9),
      ('Gym Membership', 'Health', 50.00, Icons.local_hospital.codePoint, 10),
      ('Water Bill', 'Utilities', 25.00, Icons.bolt.codePoint, 11),
      ('KFC', 'Food', 18.30, Icons.restaurant.codePoint, 12),
      ('Train Ticket', 'Travel', 45.00, Icons.flight.codePoint, 13),
      ('H&M', 'Shopping', 75.50, Icons.shopping_bag.codePoint, 14),
      ('Disney+', 'Entertainment', 13.99, Icons.movie.codePoint, 15),
      ('Dentist', 'Health', 120.00, Icons.local_hospital.codePoint, 16),
      ('Internet Bill', 'Utilities', 55.00, Icons.bolt.codePoint, 17),
      ('Pizza Hut', 'Food', 28.00, Icons.restaurant.codePoint, 18),
      ('Airbnb', 'Travel', 340.00, Icons.flight.codePoint, 19),
      ('Zara', 'Shopping', 95.00, Icons.shopping_bag.codePoint, 20),
      ('YouTube Premium', 'Entertainment', 11.99, Icons.movie.codePoint, 21),
      ('Eye Checkup', 'Health', 80.00, Icons.local_hospital.codePoint, 22),
      ('Gas Bill', 'Utilities', 40.00, Icons.bolt.codePoint, 23),
      ('Starbucks', 'Food', 12.50, Icons.restaurant.codePoint, 24),
      ('Taxi', 'Travel', 28.00, Icons.flight.codePoint, 25),
      ('Apple Store', 'Shopping', 199.00, Icons.shopping_bag.codePoint, 26),
      ('Concert Ticket', 'Entertainment', 85.00, Icons.movie.codePoint, 27),
      ('Vitamins', 'Health', 35.00, Icons.local_hospital.codePoint, 28),
      ('Phone Bill', 'Utilities', 60.00, Icons.bolt.codePoint, 29),
      ('McDonald\'s', 'Food', 15.20, Icons.restaurant.codePoint, 30),
      ('Bus Pass', 'Travel', 30.00, Icons.flight.codePoint, 31),
      ('IKEA', 'Shopping', 150.00, Icons.shopping_bag.codePoint, 32),
      ('Game Purchase', 'Entertainment', 59.99, Icons.movie.codePoint, 33),
      ('Blood Test', 'Health', 65.00, Icons.local_hospital.codePoint, 34),
      ('Maintenance', 'Utilities', 90.00, Icons.bolt.codePoint, 35),
      ('Dominos', 'Food', 24.60, Icons.restaurant.codePoint, 36),
      ('Flight Upgrade', 'Travel', 120.00, Icons.flight.codePoint, 37),
      ('ASOS', 'Shopping', 110.00, Icons.shopping_bag.codePoint, 38),
      ('Amazon Prime', 'Entertainment', 14.99, Icons.movie.codePoint, 39),
      ('Consultation', 'Health', 95.00, Icons.local_hospital.codePoint, 40),
      ('Cable TV', 'Utilities', 45.00, Icons.bolt.codePoint, 41),
      ('Sushi Bar', 'Food', 55.00, Icons.restaurant.codePoint, 42),
      ('Car Rental', 'Travel', 280.00, Icons.flight.codePoint, 43),
      ('Mango', 'Shopping', 88.00, Icons.shopping_bag.codePoint, 44),
      ('Museum Entry', 'Entertainment', 20.00, Icons.movie.codePoint, 45),
      ('Supplements', 'Health', 45.00, Icons.local_hospital.codePoint, 46),
      ('Home WiFi', 'Utilities', 70.00, Icons.bolt.codePoint, 47),
      ('Burger King', 'Food', 17.40, Icons.restaurant.codePoint, 48),
      ('Metro Card', 'Travel', 35.00, Icons.flight.codePoint, 49),
      ('Adidas', 'Shopping', 125.00, Icons.shopping_bag.codePoint, 50),
      ('Book Club', 'Entertainment', 25.00, Icons.movie.codePoint, 51),
      ('Massage', 'Health', 70.00, Icons.local_hospital.codePoint, 52),
      ('Parking Fee', 'Utilities', 20.00, Icons.bolt.codePoint, 53),
      ('Café Latte', 'Food', 8.50, Icons.restaurant.codePoint, 54),
      ('Airport Transfer', 'Travel', 60.00, Icons.flight.codePoint, 55),
      ('Mango Outlet', 'Shopping', 60.00, Icons.shopping_bag.codePoint, 56),
    ];

    return entries.map((e) {
      final (title, cat, amt, icon, idx) = e;
      return TransactionModel(
        id: 'txn_$idx',
        title: title,
        amount: amt,
        category: cat,
        date: now.subtract(Duration(days: idx % 30, hours: idx * 3 % 24)),
        iconCode: icon,
      );
    }).toList();
  }
}
