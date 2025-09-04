// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:facebook_app/core/constants/app_colors.dart';
import 'package:facebook_app/core/constants/constants.dart';
import 'package:facebook_app/features/auth/presentation/widgets/gender_radio_tile.dart';
import 'package:flutter/material.dart';

class GenderPicker extends StatelessWidget {
  final String? gender;
  final Function(String? value) onChanged;
  const GenderPicker({
    Key? key,
    this.gender,
    required this.onChanged,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: Constants.defaultPadding,
      decoration: BoxDecoration(
        color: AppColors.darkWhiteColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          GenderRadioTile(
            title: 'Male',
            value: 'male',
            selectedValue: gender,
            onChanged: onChanged,
          ),
            GenderRadioTile(
            title: 'Female',
            value: 'female',
            selectedValue: gender,
            onChanged: onChanged,
          ),
        ],
      ),

    );
  }
}
