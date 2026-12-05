// 접었다 펼 수 있는 입력칸 (효능, 복용법, 주의사항)

import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';

class CollapsibleField extends StatefulWidget {
  const CollapsibleField({
    super.key,
    required this.label,
    required this.controller,
    required this.hint,
  });

  final String label;
  final TextEditingController controller;
  final String hint;

  @override
  State<CollapsibleField> createState() => CollapsibleFieldState();
}

class CollapsibleFieldState extends State<CollapsibleField> {
  // 펼쳐져 있는지 (처음엔 접힘)
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
      ),
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 제목 줄: 누르면 펼치고 접음
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () => setState(() => _expanded = !_expanded),
            child: Row(
              children: [
                Text(
                  widget.label,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textSub,
                  ),
                ),
                const Spacer(),
                Icon(
                  _expanded ? Icons.expand_less : Icons.expand_more,
                  size: 20,
                  color: AppColors.textSub,
                ),
              ],
            ),
          ),
          // 펼쳐졌을 때: 입력칸
          if (_expanded) ...[
            const SizedBox(height: 8),
            TextField(
              controller: widget.controller,
              minLines: 2,
              maxLines: 12,
              style: const TextStyle(
                fontSize: 13,
                color: AppColors.textMain,
                height: 1.5,
              ),
              decoration: InputDecoration(
                border: InputBorder.none,
                isDense: true,
                hintText: widget.hint,
                hintStyle: const TextStyle(color: AppColors.textSub),
              ),
            ),
          ] else
            // 접혀 있을 때: 입력한 내용 한 줄 미리보기
            ListenableBuilder(
              listenable: widget.controller,
              builder: (context, _) {
                final text = widget.controller.text.trim();
                return Padding(
                  padding: const EdgeInsets.only(top: 6),
                  child: Text(
                    text.isEmpty ? widget.hint : text.replaceAll('\n', ' '),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 12,
                      height: 1.4,
                      color: text.isEmpty
                          ? AppColors.textSub
                          : AppColors.textMain,
                    ),
                  ),
                );
              },
            ),
        ],
      ),
    );
  }
}
