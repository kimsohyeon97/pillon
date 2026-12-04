// 보관함 탭: 등록한 약 목록과 "+ 약 추가" 버튼

import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';
import '../../utils/drug_name.dart';
import '../../utils/schedule_labels.dart';
import '../../models/sample_medicine.dart';
import '../../widgets/common/app_button.dart';
import '../../screens/storage/add_medicine_screen.dart';

// 화면에 보여 줄 예시 약 목록
const _sampleMedicines = [
  SampleMedicine(name: '타이레놀정500밀리그램(아세트아미노펜)', weekdays: 127, slots: [0, 2]),
  SampleMedicine(name: '이소티논연질캡슐10밀리그램(이소트레티노인)', weekdays: 21, slots: [2]),
  SampleMedicine(name: '비타민D', weekdays: 127, slots: [0]),
];

// 요일 숫자를 글자로 바꿈. 예) 127 -> "매일", 21 -> "월,수,금"
String _daysOf(int weekdays) {
  if (weekdays == 127) return '매일';
  return [
    for (var i = 0; i < 7; i++)
      if (weekdays & (1 << i) != 0) weekdayNames[i],
  ].join(',');
}

// 목록에 보여 줄 한 줄 요약. 예) "매일 · 아침, 저녁", "월,수,금 · 저녁"
String medicineSummary(SampleMedicine item) {
  if (item.slots.isEmpty) return '복용 스케줄 없음';
  final slots = item.slots.map((s) => slotNames[s]).join(', ');
  return '${_daysOf(item.weekdays)} · $slots';
}

class StorageScreen extends StatelessWidget {
  const StorageScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        scrolledUnderElevation: 0,
        surfaceTintColor: Colors.transparent,
        centerTitle: true,
        title: const Text(
          '보관함',
          style: TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.w700,
            color: AppColors.textMain,
          ),
        ),
      ),
      // 누르면 약 추가 화면으로 이동
      floatingActionButton: AppButton(
        label: '약 추가',
        icon: Icons.add_rounded,
        expand: false,
        onTap: () {
          Navigator.of(
            context,
          ).push(MaterialPageRoute(builder: (_) => const AddMedicineScreen()));
        },
      ),
      // 약이 없으면 안내 글자, 있으면 약 목록
      body: _sampleMedicines.isEmpty
          ? const Center(
              child: Text(
                '아직 등록한 약이 없어요',
                style: TextStyle(fontSize: 15, color: AppColors.textSub),
              ),
            )
          : ListView(
              padding: const EdgeInsets.fromLTRB(
                AppColors.screenMargin,
                AppColors.cardGap,
                AppColors.screenMargin,
                96, // 아래 "+ 약 추가" 버튼에 목록이 가려지지 않게 비워 둔 자리
              ),
              children: [
                // 흰 카드 하나에 약을 한 줄씩 나열
                ClipRRect(
                  borderRadius: BorderRadius.circular(AppColors.cardRadius),
                  child: Material(
                    color: AppColors.surface,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      child: Column(
                        children: [
                          for (final item in _sampleMedicines)
                            _MedicineRow(item),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
    );
  }
}

// 보관함 목록의 약 한 줄 (이미지, 약 이름)
class _MedicineRow extends StatelessWidget {
  const _MedicineRow(this.item);

  final SampleMedicine item;

  @override
  Widget build(BuildContext context) {
    // 줄을 누르면 수정 화면으로 이동
    return InkWell(
      onTap: () {
        Navigator.of(context).push(
          MaterialPageRoute(builder: (_) => AddMedicineScreen(existing: item)),
        );
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        child: Row(
          children: [
            // 약 이미지 자리
            SizedBox(
              width: 44,
              height: 44,
              child: Image.asset(
                'assets/images/pill_round_white.png',
                fit: BoxFit.contain,
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    shortDrugName(item.name),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textMain,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    medicineSummary(item),
                    style: const TextStyle(
                      fontSize: 13,
                      color: AppColors.textSub,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
