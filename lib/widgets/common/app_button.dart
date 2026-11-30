// 앱 전체에서 같이 쓰는 버튼. 흰 바탕에 진회색 글자의 둥근 버튼

import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';

// 누르고 있는지(_pressed)를 기억해야 해서 StatefulWidget으로 만듦
class AppButton extends StatefulWidget {
  const AppButton({
    super.key,
    required this.label,
    required this.onTap,
    this.icon,
    this.expand = true,
  });

  final String label;
  final VoidCallback onTap;
  final IconData? icon;
  final bool expand;

  @override
  State<AppButton> createState() => _AppButtonState();
}

class _AppButtonState extends State<AppButton> {
  bool _pressed = false; // 지금 손가락으로 누르고 있는지

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      // 누름 시작 / 뗌 / 취소(손가락이 밖으로 벗어남)를 알려 줌
      onTapDown: (_) => setState(() => _pressed = true),
      onTapUp: (_) => setState(() => _pressed = false),
      onTapCancel: () => setState(() => _pressed = false),
      onTap: widget.onTap,
      // 누르는 동안 버튼이 97% 크기로 살짝 작아짐
      child: AnimatedScale(
        scale: _pressed ? 0.97 : 1,
        duration: const Duration(milliseconds: 100),
        // 누르는 동안 바탕색이 부드럽게 진해짐
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 100),
          height: 54,
          width: widget.expand ? double.infinity : null,
          padding: const EdgeInsets.symmetric(horizontal: 24),
          decoration: BoxDecoration(
            color: _pressed ? AppColors.fillPressed : AppColors.surface,
            borderRadius: BorderRadius.circular(18),
          ),
          child: Row(
            mainAxisSize: widget.expand ? MainAxisSize.max : MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // 아이콘이 있을 때만 아이콘과 간격을 넣음
              if (widget.icon != null) ...[
                Icon(widget.icon, size: 20, color: AppColors.textBody),
                const SizedBox(width: 6),
              ],
              Text(
                widget.label,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  letterSpacing: -0.2,
                  color: AppColors.textBody,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
