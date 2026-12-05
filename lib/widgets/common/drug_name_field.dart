// 약 이름 입력칸 (식약처 검색은 나중에 추가)

import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';

class DrugNameField extends StatefulWidget {
  const DrugNameField({super.key, required this.controller});

  final TextEditingController controller;

  @override
  State<DrugNameField> createState() => _DrugNameFieldState();
}

class _DrugNameFieldState extends State<DrugNameField> {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(14),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: TextField(
        controller: widget.controller,
        style: const TextStyle(fontSize: 15, color: AppColors.textMain),
        decoration: const InputDecoration(
          border: InputBorder.none,
          isDense: true,
          contentPadding: EdgeInsets.symmetric(vertical: 14),
          hintText: '약 이름을 입력하세요',
          hintStyle: TextStyle(color: AppColors.textSub),
        ),
      ),
    );
  }
}
