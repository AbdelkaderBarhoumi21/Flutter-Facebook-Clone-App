// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';

class GenderRadioTile extends StatelessWidget {
  final String title;
  final String value;
  final String? selectedValue;
  final Function(String?)? onChanged;
  const GenderRadioTile({
    Key? key,
    required this.title,
    required this.value,
    required this.selectedValue,
    required this.onChanged,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title),
        Radio.adaptive(
          value: value,
          groupValue: selectedValue,
          onChanged: onChanged,
        )
      ],
    );
  }
}
