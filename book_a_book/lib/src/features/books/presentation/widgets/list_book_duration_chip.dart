import 'package:flutter/material.dart';

import 'list_book_styles.dart';

class ListBookDurationChip extends StatelessWidget {
  const ListBookDurationChip({
    super.key,
    required this.days,
    required this.selected,
    required this.onSelected,
  });

  final int days;
  final bool selected;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    return ChoiceChip(
      label: Text('$days days'),
      selected: selected,
      onSelected: (_) => onSelected(days),
      selectedColor: ListBookColors.green,
      backgroundColor: Colors.white,
      labelStyle: listBookSans(
        14,
        FontWeight.w500,
        color: selected ? const Color(0xFFA7E5B5) : ListBookColors.ink,
      ),
      side: BorderSide(
        color: selected ? ListBookColors.forest : ListBookColors.border,
      ),
      shape: const StadiumBorder(),
    );
  }
}
