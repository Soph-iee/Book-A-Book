import 'package:book_a_book/src/features/books/domain/book.dart';
import 'package:flutter/material.dart';

import 'list_book_styles.dart';

class ListBookConditionChip extends StatelessWidget {
  const ListBookConditionChip({
    super.key,
    required this.condition,
    required this.selected,
    required this.onSelected,
  });

  final BookCondition condition;
  final bool selected;
  final ValueChanged<BookCondition> onSelected;

  @override
  Widget build(BuildContext context) {
    return ChoiceChip(
      label: Text(condition.label),
      selected: selected,
      onSelected: (_) => onSelected(condition),
      selectedColor: ListBookColors.green,
      backgroundColor: Colors.white,
      labelStyle: listBookSans(
        13,
        FontWeight.w600,
        color: selected ? const Color(0xFFA7E5B5) : ListBookColors.ink,
      ),
      side: BorderSide(
        color: selected ? ListBookColors.forest : ListBookColors.border,
      ),
      shape: const StadiumBorder(),
    );
  }
}
