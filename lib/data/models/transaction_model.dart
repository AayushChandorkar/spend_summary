import 'package:hive/hive.dart';
import '../../domain/entities/transaction.dart';

class TransactionModel extends Transaction {
  const TransactionModel({
    required super.id,
    required super.title,
    required super.amount,
    required super.category,
    required super.date,
    required super.iconCode,
  });

  factory TransactionModel.fromEntity(Transaction t) => TransactionModel(
        id: t.id,
        title: t.title,
        amount: t.amount,
        category: t.category,
        date: t.date,
        iconCode: t.iconCode,
      );

  Map<String, dynamic> toMap() => {
        'id': id,
        'title': title,
        'amount': amount,
        'category': category,
        'date': date.millisecondsSinceEpoch,
        'iconCode': iconCode,
      };

  factory TransactionModel.fromMap(Map map) => TransactionModel(
        id: map['id'] as String,
        title: map['title'] as String,
        amount: (map['amount'] as num).toDouble(),
        category: map['category'] as String,
        date: DateTime.fromMillisecondsSinceEpoch(map['date'] as int),
        iconCode: map['iconCode'] as int,
      );
}

class TransactionAdapter extends TypeAdapter<Map> {
  @override
  final int typeId = 0;

  @override
  Map read(BinaryReader reader) {
    final len = reader.readInt();
    final map = <String, dynamic>{};
    for (var i = 0; i < len; i++) {
      final key = reader.readString();
      final type = reader.readByte();
      dynamic value;
      switch (type) {
        case 0:
          value = reader.readString();
          break;
        case 1:
          value = reader.readDouble();
          break;
        case 2:
          value = reader.readInt();
          break;
      }
      map[key] = value;
    }
    return map;
  }

  @override
  void write(BinaryWriter writer, Map obj) {
    writer.writeInt(obj.length);
    obj.forEach((key, value) {
      writer.writeString(key as String);
      if (value is String) {
        writer.writeByte(0);
        writer.writeString(value);
      } else if (value is double) {
        writer.writeByte(1);
        writer.writeDouble(value);
      } else if (value is int) {
        writer.writeByte(2);
        writer.writeInt(value);
      }
    });
  }
}
