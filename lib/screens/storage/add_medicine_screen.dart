// 약 추가 / 수정 화면
// 보관함에서 "약 추가"를 누르면 추가 화면, 목록의 약을 누르면 수정 화면으로 열림

import 'package:flutter/material.dart';

import '../../models/sample_medicine.dart';
import '../../theme/app_colors.dart';
import '../../widgets/common/app_button.dart';

class AddMedicineScreen extends StatefulWidget {
  const AddMedicineScreen({super.key, this.existing});

  // 수정할 약 (null이면 새로 추가)
  final SampleMedicine? existing;

  @override
  State<AddMedicineScreen> createState() => _AddMedicineScreenState();
}

class _AddMedicineScreenState extends State<AddMedicineScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios_new,
            size: 20,
            color: AppColors.textMain,
          ),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Text(
          widget.existing == null ? '약 추가' : '약 수정',
          style: const TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.bold,
            color: AppColors.textMain,
          ),
        ),
      ),
      // 위: 입력칸 목록 / 아래: 추가(저장) 버튼
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(20),
              children: const [],
            ),
          ),
          SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 12),
              child: AppButton(
                label: widget.existing == null ? '이 약 추가하기' : '저장하기',
                onTap: () {}, // 저장은 마일스톤 9에서 연결
              ),
            ),
          ),
        ],
      ),
    );
  }
}
