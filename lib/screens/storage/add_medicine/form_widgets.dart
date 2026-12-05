// 약 추가/수정 화면에서 쓰는 입력 양식 위젯 모음

import 'package:flutter/material.dart';

import '../../../theme/app_colors.dart';

// 입력칸 위의 작은 회색 제목
class FormLabel extends StatelessWidget {
  const FormLabel(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w600,
          color: AppColors.textSub,
        ),
      ),
    );
  }
}

// 회색 상자 안의 여러 줄 입력칸 (메모용)
class FormTextBox extends StatelessWidget {
  const FormTextBox(this.controller, this.hint, this.minLines, {super.key});

  final TextEditingController controller;
  final String hint;
  final int minLines;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
      ),
      padding: const EdgeInsets.all(12),
      child: TextField(
        controller: controller,
        minLines: minLines,
        maxLines: 12,
        style: const TextStyle(
          fontSize: 13,
          color: AppColors.textMain,
          height: 1.5,
        ),
        decoration: InputDecoration(
          border: InputBorder.none,
          isDense: true,
          hintText: hint,
          hintStyle: const TextStyle(color: AppColors.textSub),
        ),
      ),
    );
  }
}
