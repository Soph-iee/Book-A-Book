import 'package:flutter/material.dart';

import 'list_book_styles.dart';

class ListBookDepositChip extends StatelessWidget {
  const ListBookDepositChip({
    super.key,
    required this.amount,
    required this.selected,
    required this.onSelected,
  });

  final int amount;
  final bool selected;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    return ChoiceChip(
      label: Text('₦${formatListBookAmount(amount)}'),
      selected: selected,
      onSelected: (_) => onSelected(amount),
      selectedColor: ListBookColors.green,
      backgroundColor: Colors.white,
      labelStyle: listBookSans(
        13,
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
