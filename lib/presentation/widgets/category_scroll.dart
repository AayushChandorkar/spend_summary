import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../domain/entities/category_spend.dart';

class CategoryScroll extends StatelessWidget {
  final List<CategorySpend> categories;
  const CategoryScroll({super.key, required this.categories});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 110,
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        scrollDirection: Axis.horizontal,
        itemCount: categories.length,
        separatorBuilder: (context, index) => const SizedBox(width: 12),
        itemBuilder: (_, i) => _CategoryChip(cat: categories[i]),
      ),
    );
  }
}

class _CategoryChip extends StatelessWidget {
  final CategorySpend cat;
  const _CategoryChip({required this.cat});

  @override
  Widget build(BuildContext context) {
    final fmt = NumberFormat.compactCurrency(symbol: '₹', decimalDigits: 0);
    return Container(
      width: 90,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFF1A1A2E),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: cat.color.withValues(alpha: 0.3)),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: cat.color.withValues(alpha: 0.15),
              shape: BoxShape.circle,
            ),
            child: Icon(
              IconData(cat.iconCode, fontFamily: 'MaterialIcons'),
              color: cat.color,
              size: 18,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            cat.name,
            style: const TextStyle(color: Colors.white70, fontSize: 10),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 2),
          Text(
            fmt.format(cat.amount),
            style: TextStyle(
              color: cat.color,
              fontSize: 11,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
